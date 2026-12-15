import Foundation

public enum SubmissionLabel {
    public static func status(_ missing: Bool, _ score: Double?, _ late: Bool, _ state: String?, _ submitted: Bool) -> String {
        if missing {
            return "missing-status"
        }
        if score != nil {
            return "graded"
        }
        if late && state == "submitted" {
            return "late-status"
        }
        if state == "submitted" || submitted {
            return "submitted"
        }
        return "not-submitted"
    }
}
