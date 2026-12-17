import Foundation

public enum BackupPreferenceKeys {
    public static let backed: [String] = [
        "backup_recipients",
        "backup_daily_enabled",
        "digest_recipients",
        "digest_daily_enabled",
        "digest_spark_overview"
    ]

    public static func select(_ values: [String: String]) -> [String: String] {
        var picked: [String: String] = [:]
        for key in backed {
            if let value = values[key] {
                picked[key] = value
            }
        }
        return picked
    }
}
