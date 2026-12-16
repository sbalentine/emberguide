import Foundation
public enum SparkConversationTitle {
    public static func valid(title: String, source: String?) -> Bool {
        let trimmed = title.trimmingCharacters(in: .whitespacesAndNewlines)
        let scalarCount = trimmed.unicodeScalars.count
        guard scalarCount >= 1, scalarCount <= 120 else { return false }
        if let source = source {
            return source == "pending" || source == "ai" || source == "manual"
        }
        return true
    }
}
