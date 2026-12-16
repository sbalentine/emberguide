import Foundation
public enum DailyGradeTimeWindow {
    public static func indices(times: [Double?], now: Double) -> [Int] {
        let cutoff = now - (7 * 24 * 60 * 60)
        var collected: [(Int, Double)] = []
        collected.reserveCapacity(times.count)
        for (index, value) in times.enumerated() {
            guard let stamp = value else { continue }
            if stamp >= cutoff && stamp <= now {
                collected.append((index, stamp))
            }
        }
        collected.sort { lhs, rhs in
            if lhs.1 != rhs.1 { return lhs.1 > rhs.1 }
            return lhs.0 > rhs.0
        }
        return collected.map { $0.0 }
    }
}
