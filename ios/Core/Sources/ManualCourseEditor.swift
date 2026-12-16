import Foundation

public enum ManualCourseEditor {
    public static func fields(name: String, now: String) -> [String: String]? {
        let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return nil }
        guard trimmed.unicodeScalars.count <= 80 else { return nil }
        return ["name": trimmed, "updated_at": now]
    }
}
