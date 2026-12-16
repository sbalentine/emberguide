import Foundation
public enum StreakCalendarDays {
    public static func days(rows: [(Int, Bool, Int?)]) -> [Int] {
        var streak: [Int] = []
        for (dayNumber, isWeekday, missingCount) in rows {
            guard isWeekday else { continue }
            guard let count = missingCount, count == 0 else { break }
            streak.append(dayNumber)
        }
        return streak
    }
}
