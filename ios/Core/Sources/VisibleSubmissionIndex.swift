import Foundation
public enum VisibleSubmissionIndex {
    public static func visible(entries: [String: [String: String]], hidden: [String]) -> [String: [String: String]] {
        var result: [String: [String: String]] = [:]
        for (courseId, assignments) in entries {
            if !hidden.contains(courseId) {
                result[courseId] = assignments
            }
        }
        return result
    }
}
