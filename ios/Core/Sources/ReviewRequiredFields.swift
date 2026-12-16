import Foundation

public enum ReviewRequiredFields {
    public static let requiredKeys: [String] = ["course_id", "assignment_id", "name", "course_name"]

    public static func valid(fields: [String: String]) -> Bool {
        for key in requiredKeys {
            guard let value = fields[key] else { return false }
            if value.isEmpty { return false }
        }
        return true
    }
}
