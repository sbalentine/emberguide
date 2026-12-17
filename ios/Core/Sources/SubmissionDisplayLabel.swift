import Foundation
public enum SubmissionDisplayLabel {
    public static func label(style: String, score: String) -> String {
        switch style {
        case "missing-status":
            return "Missing"
        case "graded":
            return "Graded · \(score)"
        case "late-status":
            return "Submitted late"
        case "submitted":
            return "Submitted"
        default:
            return "Not submitted"
        }
    }
}
