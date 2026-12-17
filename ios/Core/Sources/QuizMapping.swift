import Foundation

public enum QuizMapping {
    public static func index(items: [(String, String?, Bool, String?)]) -> [String: String] {
        var known: [String: String] = [:]
        for (type, contentID, hasAssignmentKey, assignmentID) in items {
            guard type == "Quiz", let cid = contentID, hasAssignmentKey else { continue }
            known[cid] = assignmentID ?? ""
        }
        return known
    }
}
