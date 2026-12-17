#if DEBUG || PERSONAL_BETA
  import Foundation
  import CryptoKit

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
      for field in ["order", "hidden", "term", "target"] {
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
        if path.count == 1, ["order", "hidden", "term", "target"].contains(key) {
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
  }
  struct WorkspaceJournal: Codable {
    var slot: UUID?
    var baseline = WorkspaceRows()
    var edits = [String: WorkspaceEdit]()
    var pending = Set<String>()
    var engineState: Data?
    var backups = [RestorePoint]()
    var staged: WorkspaceRows?
    mutating func capture(_ rows: WorkspaceRows) throws {
      let clock = (edits.values.map(\.clock).max() ?? 0) + 1
      for key in Set(rows.keys).union(baseline.keys) where rows[key] != baseline[key] {
        var fields: [String]?
        if let old = baseline[key], let new = rows[key],
          ["work/", "weights/", "reviews/", "edits/"].contains(where: key.hasPrefix)
            || key == "term"
        {
          guard let a = try JSONSerialization.jsonObject(with: old) as? [String: NSObject],
            let b = try JSONSerialization.jsonObject(with: new) as? [String: NSObject]
          else { throw SyncIssue.changed }
          fields = Set(a.keys).union(b.keys).filter { a[$0] != b[$0] }.sorted()
        }
        let edit = WorkspaceEdit(clock: clock, key: key, value: rows[key], fields: fields)
        edits[edit.id] = edit
        pending.insert(edit.id)
      }
      baseline = rows
    }
    func merged() throws -> WorkspaceRows {
      var rows = WorkspaceRows()
      for edit in edits.values.sorted(by: { ($0.clock, $0.id) < ($1.clock, $1.id) }) {
        if let fields = edit.fields, let value = edit.value {
          guard let old = rows[edit.key] else { continue }
          guard var a = try JSONSerialization.jsonObject(with: old) as? [String: Any],
            let b = try JSONSerialization.jsonObject(with: value) as? [String: Any]
          else { throw SyncIssue.changed }
          for field in fields { a[field] = b[field] }
          rows[edit.key] = try JSONSerialization.data(withJSONObject: a, options: .sortedKeys)
        } else {
          rows[edit.key] = edit.value
        }
      }
      return rows
    }
  }
#endif
