import Foundation
public enum SuggestionNameSnapshot {
    public static func names(rows: [(String, String)]) -> [String: String] {
        var result: [String: String] = [:]
        for (identifier, name) in rows where result[identifier] == nil {
            result[identifier] = String(name.prefix(300))
        }
        return result
    }
}
