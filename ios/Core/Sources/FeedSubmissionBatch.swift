import Foundation

public enum FeedSubmissionBatch {
    public static func types(previous: Bool?, complete: Bool, newComments: Int) -> [String] {
        guard previous != nil else { return [] }

        var events: [String] = []

        if complete, previous == false {
            events.append("assignment_submitted")
        }

        let added = newComments > 0 ? newComments : 0
        if added > 0 {
            events.append(contentsOf: Array(repeating: "teacher_feedback_added", count: added))
        }

        return events
    }
}
