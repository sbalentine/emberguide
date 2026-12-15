import Foundation

public enum PlannerDayLabel {
    public static func text(_ due: Date?, today: Date, zone: TimeZone) -> String {
        guard let due = due else { return "No due date" }
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = zone
        let todayDay = calendar.startOfDay(for: today)
        let dueDay = calendar.startOfDay(for: due)
        if dueDay == todayDay {
            return "Today"
        }
        if let tomorrow = calendar.date(byAdding: .day, value: 1, to: todayDay), dueDay == tomorrow {
            return "Tomorrow"
        }
        let formatter = DateFormatter()
        formatter.calendar = calendar
        formatter.timeZone = zone
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "EEEE, MMMM d"
        return formatter.string(from: due)
    }
}
