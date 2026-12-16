import Foundation

public enum DigestAvailableSections {
    public static let base: [String] = [
        "profile_name",
        "grade_snapshot",
        "missing",
        "due_today",
        "due_tomorrow",
        "important_calendar_dates",
        "recent_grades",
        "unreviewed_grades",
        "data",
        "mappings"
    ]

    public static let optional: String = "spark_overview"

    public static func keys(include: Bool, enabled: Bool) -> [String] {
        var result = base
        if include && enabled {
            result.append(optional)
        }
        return result
    }
}
