import Foundation

public enum SuggestionBadCategories {
    public static func invalid(choices: [String: String], allowed: [String]) -> [String] {
        let known = Set(allowed)
        var flagged: [String] = []
        for (assignmentKey, categoryID) in choices {
            if !known.contains(categoryID) {
                flagged.append(assignmentKey)
            }
        }
        return flagged.sorted()
    }
}
