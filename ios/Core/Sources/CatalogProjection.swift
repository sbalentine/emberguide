import Foundation
public enum CatalogProjection {
    private static let assignmentFields: [String] = [
        "id", "course_id", "name", "due_at", "unlock_at", "lock_at",
        "points_possible", "submission_types", "html_url",
        "is_quiz_assignment", "quiz_id", "locked_for_user", "updated_at"
    ]

    public static func fields(record: [String: String]) -> [String: String] {
        var projected: [String: String] = [:]
        for (key, value) in record {
            if assignmentFields.contains(key) {
                projected[key] = value
            }
        }
        return projected
    }
}
