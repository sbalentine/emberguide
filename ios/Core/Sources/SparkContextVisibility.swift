import Foundation

public enum SparkContextVisibility {
    public static func include(student: String, visible: [String], notes: [String: String]) -> Bool {
        if !student.isEmpty {
            return true
        }
        let visibleClasses = Set(visible)
        for (classID, note) in notes where visibleClasses.contains(classID) {
            if !note.isEmpty {
                return true
            }
        }
        return false
    }
}
