import Foundation

public enum BackupDisplayName {
    public static func filename(_ date: Date, zone: TimeZone) -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.calendar = Calendar(identifier: .gregorian)
        formatter.timeZone = zone
        formatter.dateFormat = "yyyy-MM-dd-HHmmss"
        return "emberguide-backup-\(formatter.string(from: date)).zip"
    }
}
