import Foundation
public enum ScheduledSendHistory {
    public static func dates(stored: [String: String]) -> [String: String] {
        var result: [String: String] = [:]
        if let backup = stored["last_backup_sent_on"] ?? stored["last_daily_sent_on"] {
            result["last_backup_sent_on"] = backup
        }
        if let digest = stored["last_digest_sent_on"] {
            result["last_digest_sent_on"] = digest
        }
        return result
    }
}
