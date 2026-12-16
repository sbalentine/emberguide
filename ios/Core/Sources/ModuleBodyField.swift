import Foundation

public enum ModuleBodyField {
    private static let contentFields: [String: String] = [
        "Page": "body",
        "Assignment": "description",
        "Quiz": "description",
        "Discussion": "message"
    ]

    public static func key(kind: String) -> String? {
        return contentFields[kind]
    }
}
