import Foundation

public enum GradingFormCategoryKeys {
    public static func ids(keys: [String]) -> [String] {
        let prefix = "grading_category_"
        let suffix = "_name"
        let allowed = Set("abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789-")
        var result: [String] = []
        for key in keys {
            guard key.hasPrefix(prefix), key.hasSuffix(suffix) else { continue }
            let id = String(key.dropFirst(prefix.count).dropLast(suffix.count))
            guard !id.isEmpty, id.allSatisfy({ allowed.contains($0) }) else { continue }
            result.append(id)
        }
        return result
    }
}
