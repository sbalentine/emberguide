import Foundation

public enum VisibleCourseGroups {
    public static func filtered(_ groups: [String: [String]], hidden: Set<String>) -> [String: [String]] {
        var result: [String: [String]] = [:]
        for (courseID, values) in groups where !hidden.contains(courseID) {
            result[courseID] = values
        }
        return result
    }
}
