import Foundation
public enum ModuleLockMessage {
    public static func label(state: String?, date: String, time: String, reason: String) -> String? {
        guard let state = state else { return nil }
        switch state {
        case "upcoming":
            if time.isEmpty {
                return "Opens \(date)"
            }
            return "Opens \(date) · \(time)"
        case "closed":
            return "Closed \(date)"
        case "locked":
            return reason.isEmpty ? "Locked in Canvas" : "Locked: \(reason)"
        default:
            return nil
        }
    }
}
