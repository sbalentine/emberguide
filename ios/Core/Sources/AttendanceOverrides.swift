import Foundation

public enum AttendanceOverrides {
    public static func school(weekday: Bool, closed: Bool, override: String?) -> Bool {
        if let override = override {
            return override == "school"
        }
        return weekday && !closed
    }
}
