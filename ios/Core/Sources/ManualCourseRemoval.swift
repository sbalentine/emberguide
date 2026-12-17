import Foundation

public enum ManualCourseRemoval {
    public static func message(_ id: String, classes: [String], assignmentClasses: [String]) -> String? {
        guard classes.contains(id) else {
            return "Class not found"
        }
        if assignmentClasses.contains(id) {
            return "Remove this class's assignments before removing the class"
        }
        return nil
    }
}
