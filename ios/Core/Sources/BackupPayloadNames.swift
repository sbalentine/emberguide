import Foundation
public enum BackupPayloadNames {
    public static func names() -> [String] {
        return [
            "canvas_cache.json",
            "manual_coursework.json",
            "grade_overrides.json",
            "grade_reviews.json",
            "course_name_mappings.json",
            "hidden_courses.json",
            "event_journal.json",
            "backup_settings.json",
            "achievement_history.json",
            "achievement_settings.json",
            "school_calendar_settings.json",
            "spark_history.json",
            "spark_settings.json",
            "student_settings.json"
        ]
    }
}
