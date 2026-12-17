import Foundation
public enum StreakEligibleRows {
    public static func indices(rows: [(Int?, Bool, Bool, String?)]) -> [Int] {
        var eligible: [(Int, Int)] = []
        for (index, row) in rows.enumerated() {
            guard let due = row.0 else { continue }
            if row.1 { continue }
            if !row.2 && row.3 != "submitted" && row.3 != "graded" { continue }
            eligible.append((due, index))
        }
        eligible.sort { lhs, rhs in
            if lhs.0 != rhs.0 { return lhs.0 > rhs.0 }
            return lhs.1 > rhs.1
        }
        return eligible.map { $0.1 }
    }
}
