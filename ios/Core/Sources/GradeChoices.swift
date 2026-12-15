import Foundation
public enum GradeChoices {
    public static func valid(_ selections: [String: String], ids: [String], categories: Set<String>) -> Bool {
        guard selections.keys.sorted() == ids.sorted() else { return false }
        for value in selections.values {
            if !categories.contains(value) { return false }
        }
        return true
    }
}
