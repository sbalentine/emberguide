import Foundation

public enum SuggestionReplyKeys {
    public static func missing(requested: [String], received: [String]) -> [String] {
        let receivedSet = Set(received)
        var seen = Set<String>()
        var result: [String] = []
        for key in requested where !receivedSet.contains(key) && !seen.contains(key) {
            seen.insert(key)
            result.append(key)
        }
        return result
    }
}
