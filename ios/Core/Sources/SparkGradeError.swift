import Foundation

public enum SparkGradeError {
    public static func line(course: String, error: String, notice: String?) -> String {
        var pieces = ["- \(course): \(error)"]
        if let notice, !notice.isEmpty {
            pieces.append(notice)
        }
        return pieces.joined(separator: " ").trimmingCharacters(in: .whitespaces)
    }
}
