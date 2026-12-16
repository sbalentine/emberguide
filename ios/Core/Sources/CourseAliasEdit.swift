import Foundation
public enum CourseAliasEdit {
    public static func edit(saved: [String: String], id: String, name: String, original: String) -> [String: String] {
        var result = saved
        let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
        if trimmed.isEmpty || trimmed == original {
            result.removeValue(forKey: id)
        } else {
            result[id] = trimmed
        }
        return result
    }
}
