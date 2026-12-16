import Foundation

public enum SuggestionReviewBuckets {
    public static func buckets(ids: [Int], choices: [Int: String]) -> [String: [Int]] {
        var grouped: [String: [Int]] = [:]
        for identifier in ids {
            guard let category = choices[identifier] else { continue }
            grouped[category, default: []].append(identifier)
        }
        return grouped
    }
}
