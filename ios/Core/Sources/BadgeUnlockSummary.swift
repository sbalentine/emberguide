import Foundation

public enum BadgeUnlockSummary {
    public static func groups(rows: [(String, Int)], after: Int) -> [String: Int] {
        var counts: [String: Int] = [:]
        for (name, value) in rows where value > after {
            counts[name, default: 0] += 1
        }
        return counts
    }
}
