import Foundation
public enum SuggestionSafePatch {
    public static func patch(choices: [String: String], eligible: [String], manual: [String: String], allowed: [String]) -> [String: String] {
        var result: [String: String] = [:]
        let allowedSet = Set(allowed)
        let eligibleSet = Set(eligible)
        for (key, category) in choices {
            if eligibleSet.contains(key), manual[key] == nil, allowedSet.contains(category) {
                result[key] = category
            }
        }
        return result
    }
}
