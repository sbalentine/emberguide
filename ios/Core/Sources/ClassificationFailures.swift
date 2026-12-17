import Foundation

public enum ClassificationFailures {
    public static func summary(errors: [(String, String)]) -> String? {
        guard !errors.isEmpty else { return nil }
        var parts: [String] = []
        for (courseID, message) in errors {
            parts.append("Course \(courseID): \(message)")
        }
        return parts.joined(separator: " ")
    }
}
