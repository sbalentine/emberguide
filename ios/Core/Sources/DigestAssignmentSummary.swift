import Foundation

public enum DigestAssignmentSummary {
    public static func line(title: String, course: String, date: String?, time: String, url: String?) -> String {
        let dueLabel: String
        if let date {
            dueLabel = "\(date) at \(time)"
        } else {
            dueLabel = "No due date"
        }
        let summary = "\(title) - \(course) - \(dueLabel)"
        if let url {
            return "\(summary)\n  \(url)"
        }
        return summary
    }
}
