import Foundation
public enum SparkHistoryQuery {
    public static func ids(rows: [(String, String, Int)], query: String) -> [String] {
        let needle = query.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        let matched = rows.filter { $0.1.lowercased().contains(needle) }
        return matched.sorted { lhs, rhs in
            if lhs.2 != rhs.2 { return lhs.2 > rhs.2 }
            return lhs.0 < rhs.0
        }.map { $0.0 }
    }
}
