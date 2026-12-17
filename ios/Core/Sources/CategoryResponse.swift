import Foundation
public enum CategoryResponse {
    public static func valid(choices: [String: String], ids: [String], categories: [String]) -> Bool {
        let choiceKeys = Array(choices.keys).sorted()
        guard choiceKeys == ids.sorted() else { return false }
        for category in choices.values {
            if !categories.contains(category) { return false }
        }
        return true
    }
}
