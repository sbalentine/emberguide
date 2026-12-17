import Foundation
public enum OnTimeEligibleOrder {
    public static func ids(rows: [(Int, Int?, Bool, Bool)]) -> [Int] {
        let eligible = rows.filter { row in
            guard let due = row.1 else { return false }
            return due >= 0 && row.2 == false && row.3
        }
        return eligible
            .sorted { lhs, rhs in
                let leftDue = lhs.1 ?? 0
                let rightDue = rhs.1 ?? 0
                if leftDue != rightDue { return leftDue > rightDue }
                return lhs.0 < rhs.0
            }
            .map { $0.0 }
    }
}
