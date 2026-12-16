import Foundation

public enum SparkNotesCleanup {
    public static func clean(notes: [String: String]) -> [String: String] {
        var result: [String: String] = [:]
        for (key, value) in notes {
            let trimmed = value.trimmingCharacters(in: .whitespacesAndNewlines)
            if !trimmed.isEmpty {
                result[key] = trimmed
            }
        }
        return result
    }
}
