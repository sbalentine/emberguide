import Foundation

public enum DigestWorkSummary {
    public static func line(name: String, course: String, date: String?, time: String?, url: String?) -> String {
        let dueLabel: String
        if let date = date, let time = time {
            dueLabel = "\(date) at \(time)"
        } else {
            dueLabel = "No due date"
        }
        var summary = "\(name) - \(course) - \(dueLabel)"
        if let url = url {
            summary += "\n  \(url)"
        }
        return summary
    }
}
