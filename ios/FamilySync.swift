#if DEBUG || PERSONAL_BETA
  import CloudKit
  import SwiftUI

  // A private default-zone record can never be part of the family's zone-wide CKShare.
  // Reuse the deployed Bytes field. Only hashed keys and explicit read decisions cross devices.
  enum FeedbackCloud {
    static func account() async throws -> String {
      try await CKContainer.default().userRecordID().recordName
    }

    static func sync(_ ledger: FeedbackLedger, workspace: String) async throws -> FeedbackLedger {
      let database = CKContainer.default().privateCloudDatabase
      let id = CKRecord.ID(recordName: "Feedback-v1-" + workspace)
      for attempt in 0..<3 {
        guard try await account() == ledger.owner else { throw SyncIssue.changed }
        try Task.checkCancellation()
        var record: CKRecord
        let remote: [String: FeedbackMark]
        do {
          record = try await database.record(for: id)
          guard record.recordType == "FamilyEdit", let bytes = record["payload"] as? Data else {
            throw SyncIssue.storage
          }
          remote = try JSONDecoder().decode([String: FeedbackMark].self, from: bytes)
        } catch let error as CKError where error.code == .unknownItem {
          record = CKRecord(recordType: "FamilyEdit", recordID: id)
          remote = [:]
        }
        var merged = ledger
        merged.merge(remote)
        guard try await account() == ledger.owner else { throw SyncIssue.changed }
        try Task.checkCancellation()
        if remote == merged.marks { return merged }
        record["payload"] = try JSONEncoder().encode(merged.marks) as NSData
        do {
          let result = try await database.modifyRecords(saving: [record], deleting: [],
            savePolicy: .ifServerRecordUnchanged, atomically: false)
          guard let saved = result.saveResults[id] else { throw SyncIssue.storage }
          _ = try saved.get()
          return merged
        } catch let error as CKError where error.code == .serverRecordChanged && attempt < 2 {
          continue
        }
      }
      throw SyncIssue.busy
    }
  }

  @MainActor final class FamilySync: NSObject, ObservableObject, CKSyncEngineDelegate {
    static let shared = FamilySync()
    lazy var container = CKContainer.default()
    @Published var status = "On this device only"
    @Published var invitation: CKShare.Metadata?
    @Published var share: CKShare?
    @Published var busy = false
    @Published var journal = WorkspaceJournal()
    @Published var engine: CKSyncEngine?
    private var store: PersonalStore!
    private var slot: UUID!
    private var verifiedAccount: String?
    private var eventFailure: String?
    private var zone: CKRecordZone.ID!
    private var url: URL!
    private var defaultsKey: String { "family." + slot.uuidString }
    var owner: Bool { zone?.ownerName == CKCurrentUserDefaultName }
    private var database: CKDatabase {
      owner ? container.privateCloudDatabase : container.sharedCloudDatabase
    }
    func stop() {
      if let previous = engine { Task { await previous.cancelOperations() } }
      engine = nil
      verifiedAccount = nil
      eventFailure = nil
      journal = WorkspaceJournal()
      zone = nil
      share = nil
      status = "On this device only"
    }
    func disable() {
      UserDefaults.standard.set(true, forKey: defaultsKey + ".paused")
      stop()
    }
    func connect(_ store: PersonalStore, enable: Bool = false, invite: CKShare.Metadata? = nil)
      async
    {
      guard !busy else { return }
      busy = true
      defer { busy = false }
      do {
        guard let login = try store.vault.load() else {
          stop()
          return
        }
        if slot != login.slot { stop() }
        self.store = store
        slot = login.slot
        let defaults = UserDefaults.standard
        let prior = defaults.stringArray(forKey: defaultsKey)
        guard
          enable || invite != nil
            || (prior != nil && !defaults.bool(forKey: defaultsKey + ".paused"))
        else { return }
        eventFailure = nil
        status = "Checking iCloud account…"
        let id = RestorePoint(try store.restore(login)).workspaceID
        let name = "Family-" + id
        let user = try await container.userRecordID().recordName
        guard prior == nil || prior?.first == user else {
          stop()
          status = "Paused. Return to the original iCloud account."
          return
        }
        status = "Opening family workspace…"
        var ownerName = prior?.last ?? CKCurrentUserDefaultName
        if let invite {
          guard invite.share.recordID.zoneID.zoneName == name,
            invite.participantPermission == .readWrite
          else { throw SyncIssue.changed }
          let accepted = try await container.accept(invite)
          ownerName = accepted.recordID.zoneID.ownerName
          invitation = nil
          stop()
        } else if prior == nil {
          // A returning participant must not silently create a second, private workspace.
          let matches = try await container.sharedCloudDatabase.allRecordZones().filter {
            $0.zoneID.zoneName == name
          }
          guard matches.count <= 1 else { throw SyncIssue.changed }
          if let shared = matches.first { ownerName = shared.zoneID.ownerName }
        }
        guard try store.vault.load()?.slot == login.slot else { throw SyncIssue.changed }
        if engine == nil {
          zone = .init(zoneName: name, ownerName: ownerName)
          url = store.folder.appendingPathComponent(id + "." + user + "." + ownerName + ".sync")
          journal =
            FileManager.default.fileExists(atPath: url.path)
            ? try JSONDecoder().decode(WorkspaceJournal.self, from: Data(contentsOf: url))
            : WorkspaceJournal()
          if journal.slot != login.slot {
            // Missing rows after reconnecting Canvas are not deletions.
            journal.baseline = [:]
            journal.staged = nil
            journal.slot = login.slot
          }
          let state = try journal.engineState.map {
            try JSONDecoder().decode(CKSyncEngine.State.Serialization.self, from: $0)
          }
          if owner && state == nil {
            do { _ = try await database.recordZone(for: zone) } catch let error as CKError
              where error.code == .zoneNotFound || error.code == .unknownItem
            {
              _ = try await database.save(CKRecordZone(zoneID: zone))
            }
          }
          guard try store.vault.load()?.slot == login.slot else { throw SyncIssue.changed }
          defaults.set(false, forKey: defaultsKey + ".paused")
          let localAuthor = GradeAuthor.current(login)
          defaults.set([user, ownerName], forKey: defaultsKey)
          let familyAuthor = GradeAuthor.current(login)
          if prior == nil, let alias = defaults.string(forKey:"gradeName." + localAuthor.id),
             defaults.string(forKey:"gradeName." + familyAuthor.id) == nil {
            defaults.set(alias,forKey:"gradeName." + familyAuthor.id)
          }
          verifiedAccount = user
          engine = CKSyncEngine(
            .init(database: database, stateSerialization: state, delegate: self))
          UIApplication.shared.registerForRemoteNotifications()
        }
        guard let engine else { return }
        let author = GradeAuthor.current(login)
        let nameKey = "gradeDefault." + author.id
        if defaults.string(forKey:nameKey) == nil, defaults.string(forKey:"gradeName." + author.id) == nil,
          let zone, let shareID = try? await database.recordZone(for:zone).share?.recordID,
          let existing = try? await database.record(for:shareID) as? CKShare,
          let components = existing.currentUserParticipant?.userIdentity.nameComponents {
          let name = GradeAuthor.clean(components.givenName ?? PersonNameComponentsFormatter().string(from:components))
          if !name.isEmpty { defaults.set(name,forKey:nameKey) }
        }
        guard engine === self.engine else { return }
        status = "Syncing…"
        try capture()
        try await engine.fetchChanges()
        guard engine === self.engine else { return }
        try apply()
        try await engine.sendChanges()
        guard engine === self.engine else { return }
        if let eventFailure { status = eventFailure; return }
        status =
          journal.pending.isEmpty
          ? "Synced at " + Date().formatted(date: .omitted, time: .shortened) : "Changes pending"
      } catch {
        status = eventFailure ?? CloudIssue.message(error) ?? "Sync paused. Check your Canvas account and local storage."
      }
    }
    private func persist() throws {
      try JSONEncoder().encode(journal).write(to: url, options: [.atomic, .completeFileProtection])
    }
    private func current() throws -> SchoolSnapshot {
      guard let login = try store.vault.load(), login.slot == slot else { throw SyncIssue.changed }
      return try store.restore(login)
    }
    func changed() {
      guard engine != nil else { return }
      do { try capture() } catch { status = "Local changes awaiting sync" }
    }
    private func capture() throws {
      let snapshot = try current()
      let point = RestorePoint(snapshot)
      let rows = try point.rows()
      guard zone.zoneName == "Family-" + point.workspaceID else { throw SyncIssue.changed }
      journal.captureActivity(snapshot.activity ?? [])
      if journal.staged == rows { journal.baseline = rows }
      journal.staged = nil
      if journal.backups.isEmpty { journal.backups.append(point) }
      if rows != journal.baseline {
        if !journal.baseline.isEmpty { remember(try point.replacingRows(journal.baseline)) }
        try journal.capture(rows, generated:snapshot.automaticCategories?.generated ?? [:])
      }
      try persist()
      if !journal.pending.isEmpty {
        status = "Changes pending"
        engine?.state.add(
          pendingRecordZoneChanges: journal.pending.map {
            .saveRecord(.init(recordName: $0, zoneID: zone))
          })
      }
    }
    private func remember(_ point: RestorePoint) {
      journal.backups.insert(point, at: 0)
      if journal.backups.count > 21 { journal.backups.remove(at: 20) }
    }
    private func apply() throws {
      try capture()
      let data = try current()
      let point = RestorePoint(data)
      let rows = try journal.merged()
      var updated = rows == journal.baseline ? data : try point.replacingRows(rows).applying(to: data)
      journal.mergeActivity(into:&updated)
      let projected = try RestorePoint(updated).rows()
      if projected != journal.baseline {
        PrivateBackups.shared.changed()
        remember(point)
      } else if updated.activity?.count == data.activity?.count { return }
      journal.staged = projected
      try persist()
      guard let login = try store.vault.load(), login.slot == slot else { throw SyncIssue.changed }
      try JSONEncoder().encode(updated).write(
        to: store.file(login), options: store.protection(login))
      journal.baseline = projected
      journal.staged = nil
      try persist()
      NotificationCenter.default.post(name: .familyChanged, object: nil)
    }
    func handleEvent(_ event: CKSyncEngine.Event, syncEngine: CKSyncEngine) async {
      guard syncEngine === engine else { return }
      do {
        switch event {
        case .accountChange(let change):
          guard FamilyAccount.canResume(change.changeType, verified: verifiedAccount) else {
            stop()
            status = "iCloud account changed. Sync paused."
            return
          }
          // Account events can clear pending engine operations. Requeue the
          // durable edits only for the account we just verified.
          try capture()
        case .stateUpdate(let update):
          journal.engineState = try JSONEncoder().encode(update.stateSerialization)
          try persist()
        case .fetchedDatabaseChanges(let changes):
          if changes.deletions.contains(where: { $0.zoneID == zone }) {
            stop()
            status = "Workspace unavailable"
          }
        case .fetchedRecordZoneChanges(let changes):
          for change in changes.modifications
          where change.record.recordID.zoneID == zone && change.record.recordType == "FamilyEdit" {
            guard let data = change.record["payload"] as? Data else { throw SyncIssue.changed }
            let edit = try JSONDecoder().decode(WorkspaceEdit.self, from: data)
            guard edit.id == change.record.recordID.recordName, edit.clock >= 0,
              edit.clock < Int.max - 1
            else { throw SyncIssue.changed }
            journal.edits[edit.id] = edit
            journal.pending.remove(edit.id)
          }
          try persist()
        case .didFetchChanges: try apply()
        case .sentRecordZoneChanges(let sent):
          for record in sent.savedRecords { journal.pending.remove(record.recordID.recordName) }
          for failure in sent.failedRecordSaves {
            if failure.error.code == .serverRecordChanged, let remote = failure.error.serverRecord,
              remote["payload"] as? Data == failure.record["payload"] as? Data
            {
              journal.pending.remove(failure.record.recordID.recordName)
              syncEngine.state.remove(pendingRecordZoneChanges: [
                .saveRecord(failure.record.recordID)
              ])
            } else {
              eventFailure = CloudIssue.message(failure.error)
            }
          }
          try persist()
          if journal.pending.isEmpty { eventFailure = nil }
          status = eventFailure ?? (journal.pending.isEmpty ? "Synced" : "Changes pending")
        default: break
        }
      } catch {
        let failure = CloudIssue.message(error) ?? "Couldn’t apply changes. Check recovery points and retry."
        eventFailure = failure
        status = failure
      }
    }
    func nextRecordZoneChangeBatch(
      _ context: CKSyncEngine.SendChangesContext, syncEngine: CKSyncEngine
    ) async -> CKSyncEngine.RecordZoneChangeBatch? {
      guard syncEngine === engine, (try? current()) != nil else { return nil }
      let pending = syncEngine.state.pendingRecordZoneChanges.filter {
        guard case .saveRecord(let id) = $0 else { return false }
        return id.zoneID == zone && journal.pending.contains(id.recordName)
          && context.options.scope.contains($0)
      }
      guard !pending.isEmpty else { return nil }
      let edits = journal.edits.filter { journal.pending.contains($0.key) }
      return await CKSyncEngine.RecordZoneChangeBatch(pendingChanges: pending) { id in
        guard let edit = edits[id.recordName] else { return nil }
        let record = CKRecord(recordType: "FamilyEdit", recordID: id)
        let encoder = JSONEncoder()
        encoder.outputFormatting = .sortedKeys
        guard let payload = try? encoder.encode(edit) else { return nil }
        record["payload"] = payload
        return record
      }
    }
    func invite() async {
      guard owner, let engine, let zone, !busy else { return }
      busy = true
      defer { busy = false }
      let db = database
      do {
        let workspace = try await db.recordZone(for: zone)
        guard engine === self.engine else { return }
        let invitationShare = try await FamilyShare.open(
          zoneID: zone, existing: workspace.share?.recordID,
          fetch: { try await db.record(for: $0) },
          save: { try await db.save($0) })
        guard engine === self.engine else { return }
        share = invitationShare
      } catch {
        guard engine === self.engine else { return }
        status = CloudIssue.message(error) ?? "Couldn’t load the family share. Sync and try again."
      }
    }
  }
  extension Notification.Name { static let familyChanged = Notification.Name("familyChanged") }
  final class FamilyAppDelegate: NSObject, UIApplicationDelegate {
    func application(
      _ application: UIApplication, configurationForConnecting session: UISceneSession,
      options: UIScene.ConnectionOptions
    ) -> UISceneConfiguration {
      let config = UISceneConfiguration(name: nil, sessionRole: session.role)
      config.delegateClass = FamilyScene.self
      return config
    }
  }
  final class FamilyScene: NSObject, UIWindowSceneDelegate {
    func scene(
      _ scene: UIScene, willConnectTo session: UISceneSession, options: UIScene.ConnectionOptions
    ) {
      if let metadata = options.cloudKitShareMetadata { FamilySync.shared.invitation = metadata }
    }
    func windowScene(
      _ windowScene: UIWindowScene, userDidAcceptCloudKitShareWith metadata: CKShare.Metadata
    ) { FamilySync.shared.invitation = metadata }
  }
  struct FamilyInvite: UIViewControllerRepresentable {
    let share: CKShare
    func makeUIViewController(context: Context) -> UICloudSharingController {
      let view = UICloudSharingController(share: share, container: FamilySync.shared.container)
      view.availablePermissions = [.allowPrivate, .allowReadWrite]
      return view
    }
    func updateUIViewController(_ view: UICloudSharingController, context: Context) {}
  }
  struct FamilySettings: View {
    @State private var editingName = false
    @State private var name = ""
    @State private var identity = ""
    @State private var revision = 0
    let store: PersonalStore
    let restore: (RestorePoint) throws -> Void
    @ObservedObject private var sync = FamilySync.shared
    @State private var selected: RestorePoint?
    var body: some View {
      Section("iCloud & family") {
        if let login = try? store.vault.load() {
          let author = GradeAuthor.current(login)
          Button {
            identity = author.id
            name = author.name
            editingName = true
          } label: {
            LabeledContent("Grade activity name",value:author.name)
          }.id(revision)
          .alert("Grade activity name",isPresented:$editingName) {
            TextField("Display name",text:$name)
            Button("Save") {
              guard let current = try? store.vault.load(), GradeAuthor.current(current).id == identity else { return }
              UserDefaults.standard.set(GradeAuthor.clean(name),forKey:"gradeName." + identity)
              revision += 1
            }
            Button("Cancel",role:.cancel) {}
          } message: { Text("Family members see this name on future edits from this device. Clear it to use the default.") }
        }
        HStack {
          if sync.busy { ProgressView() }
          Text(sync.status).font(.footnote)
        }
        if sync.engine == nil {
          Button("Enable iCloud and merge local work") {
            Task { await sync.connect(store, enable: true) }
          }
        } else {
          Button("Sync now") { Task { await sync.connect(store) } }
          if sync.owner { Button("Invite family") { Task { await sync.invite() } } }
          DisclosureGroup("Local sync snapshots") {
            ForEach(sync.journal.backups) { point in
              Button(
                point.created.formatted(date: .abbreviated, time: .standard)
                  + " · \(point.assignments) assignments"
              ) { selected = point }
            }
          }
          Button("Pause on this device") { sync.disable() }
        }
        Text(
          "Sync local work, grade changes, names, reasons, calendar and preferences for this Canvas student. Invited family members can edit everything shared. Tokens stay on this device."
        ).font(.caption)
      }.disabled(sync.busy)
        .sheet(
          isPresented: Binding(get: { sync.share != nil }, set: { if !$0 { sync.share = nil } })
        ) {
          if let share = sync.share { FamilyInvite(share: share) }
        }
        .confirmationDialog(
          "Replace local work and sync the restored version?",
          isPresented: Binding(get: { selected != nil }, set: { if !$0 { selected = nil } }),
          titleVisibility: .visible, presenting: selected
        ) { point in
          Button("Restore and sync", role: .destructive) {
            do { try restore(point) } catch {
              sync.status = "Restore failed. Check space in Recovery points."
            }
          }
        }
    }
  }
#endif

#if DEBUG || PERSONAL_BETA
private struct BackupHeading: View {
    let version: BackupVersion
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(version.created.formatted(date: .abbreviated, time: .standard))
            Text("\(version.count) local assignments").font(.caption).foregroundStyle(.secondary)
        }
    }
}

struct BackupSettings: View {
    @ObservedObject var backups: PrivateBackups
    let restore: (RestorePoint) throws -> Void
    @State private var selection: BackupVersion?

    var body: some View {
        Form {
            Section {
                Toggle("Automatic backups", isOn: Binding(
                    get: { backups.enabled },
                    set: { value in Task { await backups.setEnabled(value) } }
                ))
                if backups.enabled {
                    Button("Back up now", systemImage: "icloud.and.arrow.up") {
                        Task { await backups.backupNow() }
                    }
                }
                if let date = backups.lastUpload {
                    LabeledContent("Last upload", value: date.formatted(date: .abbreviated, time: .shortened))
                }
                HStack {
                    if backups.busy { ProgressView() }
                    Text(backups.status).font(.footnote).foregroundStyle(.secondary)
                }
            } footer: {
                Text("Save local assignments, grade changes, class settings and calendar dates to your private iCloud account. The newest 30 versions are kept separately from family sync. Canvas sign-in details stay on this device.")
            }

            Section {
                Button("Load backup history", systemImage: "clock.arrow.circlepath") {
                    Task { await backups.refresh() }
                }
                ForEach(backups.versions) { version in
                    Button { selection = version } label: {
                        HStack {
                            BackupHeading(version: version)
                            Spacer()
                            Text("Restore…")
                        }
                    }
                }
            } header: {
                Text("Saved versions")
            } footer: {
                Text("After reinstalling, connect the same Canvas student and load history with the original iCloud account. You can restore with automatic backups off.")
            }
        }
        .disabled(backups.busy)
        .navigationTitle("Private iCloud backups")
        .navigationBarTitleDisplayMode(.inline)
        .alert("Restore this version?", isPresented: Binding(
            get: { selection != nil }, set: { if !$0 { selection = nil } }
        ), presenting: selection) { version in
            Button("Restore backup", role: .destructive) {
                Task { await backups.restore(version, apply: restore) }
            }
            Button("Cancel", role: .cancel) {}
        } message: { version in
            Text("Replace local work with the version from \(version.created.formatted(date: .abbreviated, time: .standard))? A recovery point will save your current work first. If family sync is enabled, restored changes will also reach family members.")
        }
    }
}
#endif
