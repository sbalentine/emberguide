import Foundation

public enum CalendarEventExpansion {
    public static func ranges(start: Int, endExclusive: Int?, repeats: [Int]) -> [[Int]] {
        let inclusiveEnd: Int
        if let endExclusive = endExclusive, endExclusive > start {
            inclusiveEnd = endExclusive - 1
        } else {
            inclusiveEnd = start
        }
        let duration = inclusiveEnd - start
        var result: [[Int]] = [[start, inclusiveEnd]]
        for repeatDay in repeats {
            result.append([repeatDay, repeatDay + duration])
        }
        return result
    }
}
