import Foundation
public enum SparkWeekdayTarget {
    public static func day(monday: Int, weekday: String) -> Int? {
        let week = ["monday", "tuesday", "wednesday", "thursday", "friday", "saturday", "sunday"]
        guard let target = week.firstIndex(of: weekday.lowercased()) else { return nil }
        return monday + target
    }
}
