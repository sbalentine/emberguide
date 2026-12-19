#if DEBUG || PERSONAL_BETA
  import Foundation
  import CryptoKit
  import CloudKit

  enum FamilyAccount {
    // A new engine may announce the already verified account as its first sign-in.
    static func canResume(_ event: CKSyncEngine.Event.AccountChange.ChangeType, verified: String?) -> Bool {
      guard case .signIn(let current) = event, let verified else { return false }
      return current.recordName == verified
    }
  }

  enum FamilyShare {
    static func open(
      zoneID: CKRecordZone.ID, existing: CKRecord.ID?,
      fetch: (CKRecord.ID) async throws -> CKRecord,
      save: (CKShare) async throws -> CKRecord
    ) async throws -> CKShare {
      let record: CKRecord
      if let existing {
        record = try await fetch(existing)
      } else {
        let new = CKShare(recordZoneID: zoneID)
        new.publicPermission = .none
        new[CKShare.SystemFieldKey.title] = "EmberGuide Family"
        do {
          record = try await save(new)
        } catch let error as CKError where CloudIssue.code(error) == .serverRecordChanged {
          // Another owner device created the zone share after we checked.
          record = try await fetch(new.recordID)
        }
      }
      guard let share = record as? CKShare, share.recordID.zoneID == zoneID else {
        throw SyncIssue.changed
      }
      return share
    }
  }

  enum CloudIssue {
    static func code(_ error: CKError) -> CKError.Code {
      error.partialErrorsByItemID?.values.compactMap { ($0 as? CKError)?.code }
        .first(where: { $0 != .batchRequestFailed }) ?? error.code
    }

    static func message(_ error: Error) -> String? {
      guard let ck = error as? CKError else { return nil }
      let code = code(ck)
      switch code {
      case .notAuthenticated: return "Check your iCloud sign-in and allow EmberGuide to use iCloud."
      case .quotaExceeded: return "Your iCloud storage is full."
      case .networkUnavailable, .networkFailure: return "Can’t reach iCloud. Check your connection."
      case .invalidArguments, .serverRejectedRequest, .badContainer, .missingEntitlement:
        return "iCloud rejected the request (CloudKit \(code.rawValue)). Check the app’s CloudKit configuration."
      case .permissionFailure: return "iCloud denied access. Check your account and sharing permissions."
      default: return "CloudKit error \(code.rawValue)."
      }
    }
  }

  // Only these recovery fields can cross the device boundary. Never serialize Login or SchoolSnapshot.
  typealias WorkspaceRows = [String: Data]
  extension RestorePoint {
    var workspaceID: String {
      SHA256.hash(data: Data("\(origin)|\(account)".utf8)).map { String(format: "%02x", $0) }
        .joined()
    }
    func rows() throws -> WorkspaceRows {
      guard
        let raw = try JSONSerialization.jsonObject(with: JSONEncoder().encode(self))
          as? [String: Any]
      else { throw SyncIssue.changed }
      var result = WorkspaceRows()
      for field in [
        "names", "work", "weights", "edits", "reviews", "aliases", "dates", "imported", "counts",
        "badges",
      ] {
        for (id, value) in raw[field] as? [String: Any] ?? [:] {
          result[field + "/" + id] = try JSONSerialization.data(
            withJSONObject: value, options: [.sortedKeys, .fragmentsAllowed])
        }
      }
      for field in ["order", "hidden", "term", "target", "autoCategorize"] {
        if let value = raw[field] {
          result[field] = try JSONSerialization.data(
            withJSONObject: value, options: [.sortedKeys, .fragmentsAllowed])
        }
      }
      return result
    }
    func replacingRows(_ rows: WorkspaceRows) throws -> RestorePoint {
      var raw: [String: Any] = [
        "origin": origin, "account": account, "id": id.uuidString,
        "created": created.timeIntervalSinceReferenceDate, "names": [:], "work": [:],
        "weights": [:],
      ]
      for (key, data) in rows {
        let path = key.components(separatedBy: "/")
        let value = try JSONSerialization.jsonObject(with: data, options: .fragmentsAllowed)
        if path.count == 1, ["order", "hidden", "term", "target", "autoCategorize"].contains(key) {
          raw[key] = value
        } else if path.count == 2,
          [
            "names", "work", "weights", "edits", "reviews", "aliases", "dates", "imported",
            "counts", "badges",
          ].contains(path[0])
        {
          var map = raw[path[0]] as? [String: Any] ?? [:]
          map[path[1]] = value
          raw[path[0]] = map
        } else {
          throw SyncIssue.changed
        }
      }
      return try JSONDecoder().decode(
        RestorePoint.self, from: JSONSerialization.data(withJSONObject: raw))
    }
  }

  // Immutable operation IDs make retries idempotent. Replay in Lamport order, breaking ties by UUID.
  struct WorkspaceEdit: Codable {
    var id = UUID().uuidString
    let clock: Int
    let key: String
    let value: Data?
    let fields: [String]?
    var assignmentIDs: [String]? = nil
    var automaticIDs: [String]? = nil
    var autoCategorize: Bool? = nil
    var activity: GradeActivity? = nil
  }
  struct WorkspaceJournal: Codable {
    var slot: UUID?
    var baseline = WorkspaceRows()
    var edits = [String: WorkspaceEdit]()
    var pending = Set<String>()
    var engineState: Data?
    var backups = [RestorePoint]()
    var staged: WorkspaceRows?
    // A nil row is a harmless no-op for older clients. Each activity has its own immutable
    // record so rapid edits survive a single sync, even when their net grade change is zero.
    mutating func captureActivity(_ history: [GradeActivity]) {
      var clock = edits.values.map(\.clock).max() ?? 0
      for event in history where event.source != .canvas && edits[event.id.uuidString] == nil {
        clock += 1
        let id = event.id.uuidString
        edits[id] = WorkspaceEdit(id:id,clock:clock,key:"activity/" + id,value:nil,fields:nil,activity:event)
        pending.insert(id)
      }
    }

    func mergeActivity(into snapshot: inout SchoolSnapshot) {
      var known = Set((snapshot.activity ?? []).map(\.id))
      let incoming = edits.values.filter { edit in edit.activity.map { !known.contains($0.id) } ?? false }
        .sorted { ($0.clock,$0.id) < ($1.clock,$1.id) }
      for edit in incoming {
        guard let event = edit.activity, edit.id == event.id.uuidString, event.source != .canvas,
              edit.key == "activity/" + edit.id, known.insert(event.id).inserted else { continue }
        snapshot.appendActivity(event)
      }
    }

    mutating func capture(_ rows: WorkspaceRows, generated: [Int:[String:String]] = [:]) throws {
      let clock = (edits.values.map(\.clock).max() ?? 0) + 1
      for key in Set(rows.keys).union(baseline.keys) where rows[key] != baseline[key] {
        var fields: [String]?
        var assignmentIDs: [String]?
        var automaticIDs: [String]?
        if let old = baseline[key], let new = rows[key],
          ["work/", "weights/", "reviews/", "edits/"].contains(where: key.hasPrefix)
            || key == "term"
        {
          guard let a = try JSONSerialization.jsonObject(with: old) as? [String: NSObject],
            let b = try JSONSerialization.jsonObject(with: new) as? [String: NSObject]
          else { throw SyncIssue.changed }
          fields = Set(a.keys).union(b.keys).filter { a[$0] != b[$0] }.sorted()
          if key.hasPrefix("weights/"), fields?.contains("assignments") == true,
            let before = a["assignments"] as? [String:String],
            let after = b["assignments"] as? [String:String] {
            assignmentIDs = Set(before.keys).union(after.keys).filter { before[$0] != after[$0] }.sorted()
            if let course = Int(key.dropFirst("weights/".count)), let choices = generated[course] {
              automaticIDs = assignmentIDs?.filter { after[$0] != nil && choices[$0] == after[$0] }
            }
          }
        }
        // Older clients replay a nil value as a harmless removal of an unknown key.
        let preference = key == "autoCategorize"
        let edit = WorkspaceEdit(clock: clock, key: key, value: preference ? nil : rows[key],
          fields: fields, assignmentIDs: assignmentIDs, automaticIDs: automaticIDs,
          autoCategorize: preference ? rows[key] != nil : nil)
        edits[edit.id] = edit
        pending.insert(edit.id)
      }
      baseline = rows
    }
    func merged() throws -> WorkspaceRows {
      var rows = WorkspaceRows()
      for edit in edits.values.sorted(by: { ($0.clock, $0.id) < ($1.clock, $1.id) }) {
        if edit.key == "autoCategorize" {
          rows[edit.key] = edit.autoCategorize == true ? Data("true".utf8) : nil
        } else if let fields = edit.fields, let value = edit.value {
          guard let old = rows[edit.key] else { continue }
          guard var a = try JSONSerialization.jsonObject(with: old) as? [String: Any],
            let b = try JSONSerialization.jsonObject(with: value) as? [String: Any]
          else { throw SyncIssue.changed }
          for field in fields {
            if field == "assignments", edit.key.hasPrefix("weights/"), let ids = edit.assignmentIDs,
              var current = a[field] as? [String:String], let changes = b[field] as? [String:String] {
              let automatic = Set(edit.automaticIDs ?? [])
              for id in ids where !automatic.contains(id) || current[id] == nil {
                current[id] = changes[id]
              }
              a[field] = current
            } else { a[field] = b[field] }
          }
          if edit.key.hasPrefix("weights/"), let categories = a["categories"] as? [[String:String]],
            let choices = a["assignments"] as? [String:String] {
            let valid = Set(categories.compactMap { $0["id"] })
            a["assignments"] = choices.filter { valid.contains($0.value) }
          }
          rows[edit.key] = try JSONSerialization.data(withJSONObject: a, options: .sortedKeys)
        } else {
          rows[edit.key] = edit.value
        }
      }
      return rows
    }
  }

  struct BackupEnvelope: Codable {
    let schema: Int
    let workspace: String
    let point: RestorePoint

    init(_ point: RestorePoint) {
      schema = 1
      workspace = point.workspaceID
      self.point = point
    }

    func validated(for workspaceID: String) throws -> RestorePoint {
      guard schema == 1, workspace == workspaceID, point.workspaceID == workspaceID else {
        throw BackupError.corrupt
      }
      return point
    }
  }

  struct BackupVersion: Identifiable, Equatable {
    let id: String
    let created: Date
    let count: Int
  }

  enum BackupPolicy {
    static func expired(_ versions: [BackupVersion], keeping: Int = 30) -> [String] {
      let keep = max(keeping, 1)
      let ordered = versions.sorted {
        if $0.created != $1.created { return $0.created > $1.created }
        return $0.id < $1.id
      }
      var seen = Set<String>()
      return ordered.map(\.id).filter { seen.insert($0).inserted }.dropFirst(keep).sorted()
    }
  }

  struct BackupQueue: Codable {
    var pending: [BackupEnvelope] = []
    var lastRows: WorkspaceRows? = nil

    mutating func enqueue(_ point: RestorePoint, force: Bool = false) throws {
      let rows = try point.rows()
      if !force, let last = lastRows, last == rows { return }
      pending.removeAll { $0.point.id == point.id }
      pending.append(BackupEnvelope(point))
      if pending.count > 3 { pending.removeFirst(pending.count - 3) }
      lastRows = rows
    }

    mutating func acknowledge(_ id: UUID) {
      pending.removeAll { $0.point.id == id }
    }
  }
#endif
