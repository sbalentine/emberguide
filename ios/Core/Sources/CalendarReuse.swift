import Foundation
public enum CalendarReuse {
    public static func action(configured: Bool, sameFeed: Bool, age: Int?, forced: Bool, failed: Bool) -> String {
        guard configured else { return "not_configured" }
        if !forced, sameFeed, let ageValue = age, ageValue < 900 {
            return "fresh"
        }
        if failed {
            return (age != nil && sameFeed) ? "stale" : "unavailable"
        }
        return "fetch"
    }
}
