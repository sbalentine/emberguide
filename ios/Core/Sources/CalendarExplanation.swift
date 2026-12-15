import Foundation

public enum CalendarExplanation {
    public static func text(_ status: String, spans: Bool) -> String {
        switch status {
        case "not_configured":
            return "Weekday estimate: no calendar connected. Manual overrides still apply."
        case "unavailable":
            return "Weekday estimate: calendar unavailable. Manual overrides still apply."
        case "stale":
            return "Calendar-adjusted estimate: refresh failed; using older calendar data."
        default:
            if spans {
                return "Calendar-adjusted estimate: review detected closures; the feed may omit some no-school days."
            } else {
                return "Calendar-adjusted estimate: the feed does not span the full school year."
            }
        }
    }
}
