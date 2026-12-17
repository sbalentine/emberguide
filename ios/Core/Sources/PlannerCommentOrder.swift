import Foundation

public enum PlannerCommentOrder {
    public static func ids(rows: [(Int, String, Int?)]) -> [Int] {
        let filtered = rows.filter { !$0.1.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }
        let sorted = filtered.sorted { lhs, rhs in
            let lDate = lhs.2 ?? 0
            let rDate = rhs.2 ?? 0
            if lDate != rDate { return lDate > rDate }
            return lhs.0 < rhs.0
        }
        return sorted.map { $0.0 }
    }
}
