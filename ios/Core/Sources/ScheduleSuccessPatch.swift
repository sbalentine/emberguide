import Foundation

public enum ScheduleSuccessPatch {
    public static func apply(state: [String: String], kind: String, day: String, success: Bool) -> [String: String] {
        var updated = state
        if success {
            updated["last_\(kind)_sent_on"] = day
        }
        return updated
    }
}
