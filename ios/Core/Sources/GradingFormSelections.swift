import Foundation
public enum GradingFormSelections {
    public static func apply(existing: [String: String], categories: [String], updates: [String: String]) -> [String: String]? {
        var result = existing
        let categorySet = Set(categories)
        result = result.filter { categorySet.contains($0.value) }
        for (key, value) in updates {
            if value.isEmpty {
                result.removeValue(forKey: key)
            } else if categorySet.contains(value) {
                result[key] = value
            } else {
                return nil
            }
        }
        return result
    }
}
