#if DEBUG || PERSONAL_BETA
  import Foundation
  import CloudKit
  import Combine

  // The cloud boundary accepts only a credential-free recovery point. A backup never
  // enters CKSyncEngine's outbox or the zone shared with family members.
  @MainActor protocol BackupCloud {
    func account() async throws -> String
    func upload(_ envelope: BackupEnvelope, owner: String) async throws
    func list(workspace: String, owner: String) async throws -> [BackupVersion]
    func read(_ id: String, workspace: String, owner: String) async throws -> RestorePoint
    func prune(_ ids: [String], workspace: String, owner: String) async throws
  }

  enum BackupError: Error {
    case account, corrupt, changed
  }

  @MainActor final class CloudKitBackups: BackupCloud {
    // Keep CloudKit uninitialized until the user opts in or requests history.
    private lazy var container = CKContainer.default()
    private var database: CKDatabase { container.privateCloudDatabase }
    private let type = "PrivateBackup"

    private func zone(_ workspace: String) -> CKRecordZone.ID {
      .init(zoneName: "Backups-v1-" + workspace, ownerName: CKCurrentUserDefaultName)
    }

    func account() async throws -> String {
      try await container.userRecordID().recordName
    }

    private func verify(_ owner: String) async throws {
      guard try await account() == owner else { throw BackupError.account }
      try Task.checkCancellation()
    }

    func upload(_ envelope: BackupEnvelope, owner: String) async throws {
      let zoneID = zone(envelope.workspace)
      try await verify(owner)
      do { _ = try await database.recordZone(for: zoneID) } catch let error as CKError
        where error.code == .zoneNotFound || error.code == .unknownItem
      {
        try await verify(owner)
        _ = try await database.save(CKRecordZone(zoneID: zoneID))
      }

      let name = envelope.point.id.uuidString
      let record = CKRecord(recordType: type, recordID: .init(recordName: name, zoneID: zoneID))
      let asset = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
      defer { try? FileManager.default.removeItem(at: asset) }
      try JSONEncoder().encode(envelope).write(
        to: asset, options: [.atomic, .completeFileProtection])
      record["payload"] = CKAsset(fileURL: asset)
      record["created"] = envelope.point.created
      record["count"] = envelope.point.assignments
      try await verify(owner)
      do { _ = try await database.save(record) } catch let error as CKError
        where error.code == .serverRecordChanged
      {
        // The previous save may have reached Apple before the client was terminated.
        let saved = try await read(name, workspace: envelope.workspace, owner: owner)
        guard try saved.rows() == envelope.point.rows() else { throw BackupError.corrupt }
      }
    }

    func list(workspace: String, owner: String) async throws -> [BackupVersion] {
      // Enumerate the private zone from the beginning without a query index or
      // downloading assets. Never return partial results for retention decisions.
      var token: CKServerChangeToken?
      var found = [String: BackupVersion]()
      do {
        repeat {
          try await verify(owner)
          let page = try await database.recordZoneChanges(
            inZoneWith: zone(workspace), since: token,
            desiredKeys: ["created", "count"], resultsLimit: 100)
          for (id, result) in page.modificationResultsByID {
            let record = try result.get().record
            guard record.recordType == type else { continue }
            guard let date = record["created"] as? Date, let count = record["count"] as? Int,
              UUID(uuidString: id.recordName) != nil
            else { throw BackupError.corrupt }
            found[id.recordName] = BackupVersion(id: id.recordName, created: date, count: count)
          }
          for deleted in page.deletions { found.removeValue(forKey: deleted.recordID.recordName) }
          token = page.changeToken
          if !page.moreComing { break }
        } while true
      } catch let error as CKError where error.code == .zoneNotFound && token == nil {
        return []
      }
      return found.values.sorted { $0.created > $1.created }
    }

    func read(_ id: String, workspace: String, owner: String) async throws -> RestorePoint {
      try await verify(owner)
      let record = try await database.record(for: .init(recordName: id, zoneID: zone(workspace)))
      guard record.recordType == type, let url = (record["payload"] as? CKAsset)?.fileURL else {
        throw BackupError.corrupt
      }
      let envelope = try JSONDecoder().decode(BackupEnvelope.self, from: Data(contentsOf: url))
      let point = try envelope.validated(for: workspace)
      guard point.id.uuidString == id else { throw BackupError.corrupt }
      return point
    }

    func prune(_ ids: [String], workspace: String, owner: String) async throws {
      for id in ids {
        try await verify(owner)
        do {
          _ = try await database.deleteRecord(
            withID: .init(recordName: id, zoneID: zone(workspace)))
        } catch let error as CKError where error.code == .unknownItem { continue }
      }
    }
  }

  private struct BackupState: Codable {
    var owner: String
    var enabled = true
    var queue = BackupQueue()
    var lastUpload: Date?
  }

  @MainActor final class PrivateBackups: ObservableObject {
    static let shared = PrivateBackups(cloud: CloudKitBackups())
    @Published private(set) var enabled = false
    @Published private(set) var busy = false
    @Published private(set) var status = "Automatic backups are off."
    @Published private(set) var versions: [BackupVersion] = []
    @Published private(set) var lastUpload: Date?

    private let cloud: BackupCloud
    private var store: PersonalStore?
    private var slot: UUID?
    private var workspace = ""
    private var historyOwner: String?
    private var state: BackupState?
    private var generation = UUID()
    private var delay: Task<Void, Never>?
    private var retryAfter = 15
    private var retryNotBefore = Date.distantPast

    init(cloud: BackupCloud) { self.cloud = cloud }

    func stop() {
      delay?.cancel()
      generation = UUID()
      store = nil
      slot = nil
      workspace = ""
      state = nil
      lastUpload = nil
      enabled = false
      busy = false
      versions = []
      historyOwner = nil
      retryAfter = 15
      retryNotBefore = .distantPast
      status = "Automatic backups are off."
    }

    private func current() throws -> RestorePoint {
      guard let store, let login = try store.vault.load(), login.slot == slot else {
        throw BackupError.changed
      }
      let point = RestorePoint(try store.restore(login))
      guard point.workspaceID == workspace else { throw BackupError.changed }
      return point
    }

    private func file() throws -> URL {
      guard let store, let login = try store.vault.load(), login.slot == slot else {
        throw BackupError.changed
      }
      return store.folder.appendingPathComponent("private-backup-" + workspace + ".json")
    }

    private func persist(_ value: BackupState) throws {
      try JSONEncoder().encode(value).write(
        to: file(), options: [.atomic, .completeFileProtection])
      state = value
      enabled = value.enabled
      lastUpload = value.lastUpload
    }

    // Open local state synchronously before family sync can replace local work.
    func activate(_ store: PersonalStore) {
      do {
        guard let login = try store.vault.load() else {
          stop()
          return
        }
        if login.slot != slot || self.store == nil {
          stop()
          self.store = store
          slot = login.slot
          workspace = RestorePoint(try store.restore(login)).workspaceID
          let url = try file()
          if FileManager.default.fileExists(atPath: url.path) {
            let value = try JSONDecoder().decode(BackupState.self, from: Data(contentsOf: url))
            for item in value.queue.pending { _ = try item.validated(for: workspace) }
            state = value
            enabled = value.enabled
            lastUpload = value.lastUpload
            if enabled { status = "Automatic backups are on." }
          }
        }
        changed()
        if enabled, state?.queue.pending.isEmpty == false { schedule(seconds: 1) }
      } catch {
        stop()
        status = "Unable to open saved backups. Unlock this device and reopen Settings."
      }
    }

    func changed() {
      guard enabled, var next = state else { return }
      do {
        let old = next.queue.lastRows
        try next.queue.enqueue(current())
        guard next.queue.lastRows != old else { return }
        try persist(next)
        status = "Changes queued on this device."
        schedule(seconds: 8)
      } catch { status = "Couldn’t queue changes. Unlock this device and retry." }
    }

    private func schedule(seconds: Int) {
      delay?.cancel()
      let wait = max(Double(seconds), retryNotBefore.timeIntervalSinceNow)
      delay = Task { [weak self] in
        do { try await Task.sleep(for: .seconds(wait)) } catch { return }
        guard let self, self.enabled else { return }
        self.delay = nil
        if self.busy {
          self.schedule(seconds: 5)
          return
        }
        await self.flush()
      }
    }

    private func check(_ ticket: UUID) throws {
      guard generation == ticket else { throw BackupError.changed }
      _ = try file()
      try Task.checkCancellation()
    }

    private func verifiedOwner(_ ticket: UUID) async throws -> String {
      let owner = try await cloud.account()
      try check(ticket)
      guard state == nil || state?.owner == owner else { throw BackupError.account }
      return owner
    }

    private func perform(_ work: (UUID, String) async throws -> Void) async {
      guard !busy, store != nil else { return }
      let ticket = generation
      busy = true
      defer { if ticket == generation { busy = false } }
      do {
        let owner = try await verifiedOwner(ticket)
        try await work(ticket, owner)
      } catch {
        guard generation == ticket else { return }
        switch error {
        case BackupError.account, BackupError.changed:
          versions = []
          historyOwner = nil
          status = "Paused. Return to the original iCloud and Canvas accounts."
        case BackupError.corrupt, is DecodingError:
          status = "Couldn’t verify this backup. Try another version."
        case SyncIssue.storage:
          status = "Restore requires a free manual recovery slot and writable storage."
        default:
          if enabled, state?.queue.pending.isEmpty == false {
            let reason = CloudIssue.message(error) ?? "Backup pending."
            status = reason + " Your backup is queued locally and will retry."
            let minimum = (error as? CKError)?.retryAfterSeconds ?? 0
            retryNotBefore = Date().addingTimeInterval(minimum)
            schedule(seconds: retryAfter)
            retryAfter = min(300, retryAfter * 2)
          } else {
            status = CloudIssue.message(error) ?? "Couldn’t complete the request. Check iCloud, storage and connectivity."
          }
        }
      }
    }

    func setEnabled(_ value: Bool) async {
      guard !busy, enabled != value else { return }
      if !value {
        guard var next = state else { return }
        next.enabled = false
        do {
          try persist(next)
          delay?.cancel()
          status = "Paused. Existing iCloud versions are unchanged."
        } catch { status = "Couldn’t pause backups. Unlock this device and retry." }
        return
      }
      await perform { _, owner in
        var next = state ?? BackupState(owner: owner)
        next.enabled = true
        try next.queue.enqueue(current(), force: true)
        try persist(next)
      }
      if enabled { await flush() }
    }

    func backupNow() async {
      guard enabled, !busy, var next = state else { return }
      do {
        try next.queue.enqueue(current(), force: true)
        try persist(next)
        await flush()
      } catch { status = "Couldn’t save a local backup. Check storage and retry." }
    }

    func flush() async {
      guard enabled, !busy, state?.queue.pending.isEmpty == false else { return }
      delay?.cancel()
      delay = nil
      status = "Backing up…"
      await perform { ticket, owner in
        // A concurrent edit may append to the queue during upload. Acknowledge
        // only the saved ID against the latest copy of the protected journal.
        let batch = state?.queue.pending ?? []
        for item in batch {
          try check(ticket)
          _ = try item.validated(for: workspace)
          try await cloud.upload(item, owner: owner)
          guard try await verifiedOwner(ticket) == owner, var next = state else {
            throw BackupError.account
          }
          next.queue.acknowledge(item.point.id)
          next.lastUpload = Date()
          try persist(next)
        }
        retryAfter = 15
        retryNotBefore = .distantPast
        status = "Backup saved."
        do {
          let complete = try await history(ticket, owner)
          if let latest = batch.last,
            complete.contains(where: { $0.id == latest.point.id.uuidString })
          {
            let expired = BackupPolicy.expired(complete)
            if !expired.isEmpty {
              try await cloud.prune(expired, workspace: workspace, owner: owner)
              try check(ticket)
              versions.removeAll { expired.contains($0.id) }
            }
          }
        } catch let failure as BackupError {
          throw failure
        } catch {
          try check(ticket)
          status = "Backup saved. Reload history to check older versions."
        }
        if state?.queue.pending.isEmpty == false { schedule(seconds: 8) }
      }
    }

    private func history(_ ticket: UUID, _ owner: String) async throws -> [BackupVersion] {
      let result = try await cloud.list(workspace: workspace, owner: owner)
      guard try await verifiedOwner(ticket) == owner else { throw BackupError.account }
      historyOwner = owner
      versions = result
      return result
    }

    func refresh() async {
      await perform { ticket, owner in
        let found = try await history(ticket, owner)
        status = found.isEmpty ? "No iCloud backups for this student." : "Backup history updated."
      }
    }

    func restore(_ version: BackupVersion, apply: (RestorePoint) throws -> Void) async {
      await perform { ticket, owner in
        guard historyOwner == owner, versions.contains(version) else { throw BackupError.account }
        let point = try await cloud.read(version.id, workspace: workspace, owner: owner)
        guard try await verifiedOwner(ticket) == owner else { throw BackupError.account }
        guard point.workspaceID == workspace, point.id.uuidString == version.id else {
          throw BackupError.corrupt
        }
        try apply(point)
        changed()
        status = "Restored. Your previous work is in Recovery points."
      }
    }
  }
#endif
