import Foundation
public enum SparkPreferenceShape {
    private static let expectedTokens: [String: String] = [
        "model": "string",
        "student_context": "string",
        "course_context": "object",
        "auto_classify_grades": "bool"
    ]

    public static func valid(types: [String: String]) -> Bool {
        for (key, token) in types {
            guard let expected = expectedTokens[key] else { return false }
            guard expected == token else { return false }
        }
        return true
    }
}
