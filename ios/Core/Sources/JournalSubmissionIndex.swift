import Foundation
public enum JournalSubmissionIndex {
    public static func flatten(_ items: [String: [String: String]]) -> [String: String] {
        var index: [String: String] = [:]
        for (courseID, submissions) in items {
            for (assignmentID, submission) in submissions {
                index["\(courseID):\(assignmentID)"] = submission
            }
        }
        return index
    }
}
