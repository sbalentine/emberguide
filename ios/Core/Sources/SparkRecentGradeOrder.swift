import Foundation
public enum SparkRecentGradeOrder {
    public static func indices(stamps: [String?], limit: Int) -> [Int] {
        guard limit > 0 else { return [] }
        let entries = stamps.enumerated().map { (index, stamp) -> (Int, String) in
            (index, stamp ?? "")
        }
        let ordered = entries.sorted { lhs, rhs in
            if lhs.1 == rhs.1 { return lhs.0 > rhs.0 }
            return lhs.1 > rhs.1
        }
        return ordered.prefix(limit).map { $0.0 }
    }
}
