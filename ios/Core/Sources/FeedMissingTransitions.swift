import Foundation
public enum FeedMissingTransitions {
    public static func events(old: [String]?, new: [String]) -> [[String]] {
        guard let previous = old else { return [] }
        let previousKeys = uniqueOrdered(previous)
        let currentKeys = uniqueOrdered(new)
        let previousSet = Set(previousKeys)
        let currentSet = Set(currentKeys)
        var result: [[String]] = []
        for key in currentKeys where !previousSet.contains(key) {
            result.append(["assignment_missing", key])
        }
        for key in previousKeys where !currentSet.contains(key) {
            result.append(["assignment_no_longer_missing", key])
        }
        return result
    }

    private static func uniqueOrdered(_ items: [String]) -> [String] {
        var seen = Set<String>()
        var output: [String] = []
        for item in items {
            if seen.insert(item).inserted {
                output.append(item)
            }
        }
        return output
    }
}
