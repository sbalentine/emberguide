import Foundation

public enum SparkRenamePreview {
    public static func allowed(title: String, statuses: [String]) -> Bool {
        let trimmed = title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard trimmed.count >= 1, trimmed.count <= 120 else { return false }
        return !statuses.contains { $0.trimmingCharacters(in: .whitespacesAndNewlines).lowercased() == "pending" }
    }
}
