import Foundation

public enum ReviewPriorityOrder {
    public static func ids(rows: [(Int, Int?, String, String)]) -> [Int] {
        rows.sorted { lhs, rhs in
            let lt = lhs.1 ?? 0
            let rt = rhs.1 ?? 0
            if lt != rt { return lt > rt }
            if lhs.2 != rhs.2 { return lhs.2 < rhs.2 }
            if lhs.3 != rhs.3 { return lhs.3 < rhs.3 }
            return lhs.0 < rhs.0
        }.map { $0.0 }
    }
}
