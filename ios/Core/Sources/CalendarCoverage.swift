import Foundation
public enum CalendarCoverage {
    public static func spans(_ ranges: [(Int, Int)], start: Int, end: Int) -> Bool {
        guard !ranges.isEmpty else { return false }
        var earliest = ranges[0].0
        var latest = ranges[0].1
        for range in ranges {
            if range.0 < earliest { earliest = range.0 }
            if range.1 > latest { latest = range.1 }
        }
        return earliest <= start && latest >= end
    }
}
