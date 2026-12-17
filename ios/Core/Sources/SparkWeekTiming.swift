import Foundation
public enum SparkWeekTiming {
    public static func label(start: Int, today: Int) -> String {
        let weekEnd = start + 6
        if weekEnd < today {
            return "past week"
        }
        if start > today {
            return "future week"
        }
        return "includes today"
    }
}
