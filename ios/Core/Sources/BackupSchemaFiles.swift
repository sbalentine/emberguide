import Foundation
public enum BackupSchemaFiles {
    public static func required(_ all: [String], version: Int) -> [String]? {
        let supported = [1, 2, 3, 5, 6, 7, 8]
        guard supported.contains(version) else { return nil }
        var omitted: Set<String> = []
        switch version {
        case 1:
            omitted = ["school_calendar_settings.json", "achievement_history.json", "achievement_settings.json", "spark_history.json"]
        case 2:
            omitted = ["achievement_history.json", "achievement_settings.json", "spark_history.json"]
        case 3:
            omitted = ["spark_history.json"]
        default:
            break
        }
        if version < 6 { omitted.insert("spark_settings.json") }
        if version < 7 { omitted.insert("student_settings.json") }
        if version < 8 { omitted.insert("grade_reviews.json") }
        return all.filter { !omitted.contains($0) }
    }
}
