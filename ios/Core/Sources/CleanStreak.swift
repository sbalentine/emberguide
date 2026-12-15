import Foundation
public enum CleanStreak {
    public static func count(_ daily: [String: Int], asOf: Date) -> Int {
        var cal = Calendar(identifier: .gregorian)
        cal.timeZone = TimeZone(identifier: "UTC")!
        let fmt = DateFormatter()
        fmt.locale = Locale(identifier: "en_US_POSIX")
        fmt.timeZone = cal.timeZone
        fmt.dateFormat = "yyyy-MM-dd"

        func isSchoolDay(_ d: Date) -> Bool {
            let w = cal.component(.weekday, from: d)
            return w >= 2 && w <= 6
        }

        var cursor = asOf
        while !isSchoolDay(cursor) {
            cursor = cal.date(byAdding: .day, value: -1, to: cursor)!
        }

        var streak = 0
        while daily[fmt.string(from: cursor)] == 0 {
            streak += 1
            cursor = cal.date(byAdding: .day, value: -1, to: cursor)!
            while !isSchoolDay(cursor) {
                cursor = cal.date(byAdding: .day, value: -1, to: cursor)!
            }
        }
        return streak
    }
}
