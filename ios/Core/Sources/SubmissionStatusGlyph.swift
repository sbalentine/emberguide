import Foundation

public enum SubmissionStatusGlyph {
    public static func icon(style: String) -> String {
        switch style {
        case "missing-status":
            return "!"
        case "graded", "late-status", "submitted":
            return "✓"
        default:
            return "○"
        }
    }
}
