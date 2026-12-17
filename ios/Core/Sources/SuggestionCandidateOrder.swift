import Foundation
public enum SuggestionCandidateOrder {
    public static func ids(graded: [String], assigned: [String: String], hidden: [String]) -> [String] {
        let hiddenSet = Set(hidden)
        var seen = Set<String>()
        var result = [String]()
        for key in graded {
            if seen.contains(key) { continue }
            seen.insert(key)
            if assigned.keys.contains(key) || hiddenSet.contains(key) { continue }
            result.append(key)
        }
        return result
    }
}
