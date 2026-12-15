import Foundation

public enum SparkMessages {
    private static let maxMessageChars = 2000
    private static let maxMessages = 12

    public static func clean(_ messages: [(role: String, content: String)]) -> [[String: String]]? {
        var cleaned: [[String: String]] = []

        for message in messages {
            let role = message.role
            guard role == "user" || role == "assistant" else { continue }

            let stripped = message.content.trimmingCharacters(in: .whitespacesAndNewlines)
            let content = String(stripped.unicodeScalars.prefix(maxMessageChars))
            guard !content.isEmpty else { continue }

            cleaned.append(["role": role, "content": content])
        }

        if cleaned.count > maxMessages {
            cleaned = Array(cleaned.suffix(maxMessages))
        }

        while let first = cleaned.first, first["role"] != "user" {
            cleaned.removeFirst()
        }

        guard let last = cleaned.last, last["role"] == "user" else {
            return nil
        }

        return cleaned
    }
}
