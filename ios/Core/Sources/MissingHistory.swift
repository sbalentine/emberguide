import Foundation
public enum MissingHistory {
    public static func record(_ previous: [Int: Int], day: Int, count: Int) -> [Int: Int] {
        var counts = previous
        counts[day] = count
        let cutoff = day - 400
        return counts.filter { $0.key >= cutoff }
    }
}
