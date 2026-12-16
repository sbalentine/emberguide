import Foundation
public enum ScheduleLegacyFlags {
    public static func flags(_ values: [String: Bool]) -> [Bool] {
        let backup: Bool
        if let stored = values["backup_daily_enabled"] {
            backup = stored
        } else {
            backup = values["daily_enabled"] == true
        }
        let digest = values["digest_daily_enabled"] == true
        let overview = values["digest_spark_overview"] == true
        return [backup, digest, overview]
    }
}
