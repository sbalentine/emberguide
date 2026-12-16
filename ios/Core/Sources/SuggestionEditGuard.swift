import Foundation

public enum SuggestionEditGuard {
    public static func valid(enabled: Bool, weighted: Bool, original: [String: String], latest: [String: String]) -> Bool {
        guard enabled, weighted else { return false }
        guard original.count == latest.count else { return false }
        for (key, originalValue) in original {
            guard let latestValue = latest[key] else { return false }
            if originalValue != latestValue { return false }
        }
        return true
    }
}
