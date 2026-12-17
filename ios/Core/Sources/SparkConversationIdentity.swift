import Foundation
public enum SparkConversationIdentity {
    public static func valid(key: String, id: String, title: String, legacy: Bool) -> Bool {
        guard !legacy, key == id else { return false }
        let trimmed = title.trimmingCharacters(in: .whitespacesAndNewlines)
        return (1...120).contains(trimmed.unicodeScalars.count)
    }
}
