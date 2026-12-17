import Foundation
public enum SparkSubjectValidation {
    public static func title(raw: String?) -> String? {
        guard let raw = raw else { return nil }
        if raw.contains("\r") || raw.contains("\n") { return nil }
        let trimmed = raw.trimmingCharacters(in: .whitespaces)
        let count = trimmed.unicodeScalars.count
        guard count >= 1 && count <= 80 else { return nil }
        return trimmed
    }
}
