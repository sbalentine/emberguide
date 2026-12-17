import Foundation
public enum ScheduledPreferenceFlags {
    public static func flags(query: [String: String]) -> [String: Bool] {
        func exact(_ key: String) -> Bool {
            return query[key] == "true"
        }
        return [
            "backup_daily_enabled": exact("backup_daily_enabled"),
            "digest_daily_enabled": exact("digest_daily_enabled"),
            "digest_spark_overview": exact("digest_spark_overview")
        ]
    }
}
