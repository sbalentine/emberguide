import Foundation
public enum ManualAssignmentEditor {
    public static func fields(name: String, course: String, classes: [String], dueISO: String?, complete: String?, now: String) -> [String: String]? {
        let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty, trimmed.count <= 255 else { return nil }
        guard classes.contains(course) else { return nil }
        guard let due = dueISO, !due.isEmpty else { return nil }
        return [
            "course_id": course,
            "name": trimmed,
            "due_at": due,
            "completed": complete == "true" ? "true" : "false",
            "updated_at": now
        ]
    }
}
