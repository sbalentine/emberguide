import Foundation

public enum CalendarRangeIntersection {
    public static func days(start: Int, end: Int, from: Int, to: Int) -> Int {
        guard start <= end, from <= to else { return 0 }
        let lowerBound = Swift.max(start, from)
        let upperBound = Swift.min(end, to)
        return upperBound >= lowerBound ? upperBound - lowerBound + 1 : 0
    }
}
