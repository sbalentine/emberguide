import Foundation
public enum GradeDateLabel {
    public static func text(_ date: Date?, zone: TimeZone) -> String {
        guard let date = date else { return "No date" }
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.timeZone = zone
        formatter.dateFormat = "MMM d"
        return formatter.string(from: date)
    }
}
