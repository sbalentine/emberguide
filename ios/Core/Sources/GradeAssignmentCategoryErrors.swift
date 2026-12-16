import Foundation
public enum GradeAssignmentCategoryErrors {
    public static func invalid(keys: [String: String], categories: [String]) -> [String] {
        let categorySet = Set(categories)
        var result: [String] = []
        for (key, category) in keys {
            let formatValid = hasValidFormat(key)
            let categoryValid = categorySet.contains(category)
            if !formatValid || !categoryValid {
                result.append(key)
            }
        }
        return result.sorted()
    }

    private static func hasValidFormat(_ key: String) -> Bool {
        for prefix in ["canvas-", "custom-"] {
            if key.hasPrefix(prefix) && key.count > prefix.count {
                return true
            }
        }
        return false
    }
}
