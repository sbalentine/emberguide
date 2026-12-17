import Foundation

public enum DigestSchedule {
    public static let backupSendHour = 3
    public static let digestSendHour = 6

    public static func due(backup: Bool, enabled: Bool, hour: Int, sentToday: Bool, attemptedToday: Bool) -> Bool {
        let targetHour = backup ? backupSendHour : digestSendHour
        return enabled && hour == targetHour && !sentToday && !attemptedToday
    }
}
