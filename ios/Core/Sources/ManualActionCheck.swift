import Foundation
public enum ManualActionCheck {
    public static func error(action: String, id: String, courses: [String], assignments: [String]) -> String? {
        switch action {
        case "create_course", "create_assignment":
            return nil
        case "update_course", "delete_course":
            return courses.contains(id) ? nil : "Class not found"
        case "update_assignment", "delete_assignment":
            return assignments.contains(id) ? nil : "Assignment not found"
        default:
            return "Invalid manual coursework action"
        }
    }
}
