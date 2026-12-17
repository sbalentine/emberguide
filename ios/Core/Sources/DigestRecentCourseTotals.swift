import Foundation
public enum DigestRecentCourseTotals {
    public static func counts(rows: [(Int, Int?)], now: Int) -> [Int: Int] {
        let cutoff = now - 604800
        var totals: [Int: Int] = [:]
        for (course, stamp) in rows {
            guard let stamp else { continue }
            guard stamp >= cutoff && stamp <= now else { continue }
            totals[course, default: 0] += 1
        }
        return totals
    }
}
