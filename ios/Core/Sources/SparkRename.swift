import Foundation
public enum SparkRename {
    public static func title(_ raw: String, statuses: [String]) -> String? {
        let trimmed = raw.trimmingCharacters(in: .whitespacesAndNewlines)
        guard trimmed.count >= 1, trimmed.unicodeScalars.count <= 120 else { return nil }
        if statuses.contains("pending") { return nil }
        return trimmed
    }
}
