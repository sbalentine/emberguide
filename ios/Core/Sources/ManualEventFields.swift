import Foundation
public enum ManualEventFields {
    public static func fields(id: String, course: String, name: String, due: String) -> [String: String] {
        return [
            "id": "manual-\(id)",
            "course_id": "manual-\(course)",
            "name": name,
            "due_at": due
        ]
    }
}
