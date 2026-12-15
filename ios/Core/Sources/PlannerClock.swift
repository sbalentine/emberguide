import Foundation
public enum PlannerClock {
    public static func text(_ due: Date?, zone: TimeZone) -> String {
        guard let due = due else { return "" }
        let formatter = DateFormatter()
        formatter.dateFormat = "h:mm a"
        formatter.timeZone = zone
        formatter.locale = Locale(identifier: "en_US_POSIX")
        return formatter.string(from: due)
    }
}
