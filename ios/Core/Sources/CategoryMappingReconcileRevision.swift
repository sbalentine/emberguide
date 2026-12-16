import Foundation

public enum CategoryMappingReconcileRevision {
    public static func merge(saved: [Int: String], suggested: [Int: String], valid: [String]) -> [Int: String] {
        let allowed = Set(valid)
        var result: [Int: String] = [:]
        for (key, value) in saved where allowed.contains(value) {
            result[key] = value
        }
        for (key, value) in suggested where result[key] == nil && allowed.contains(value) {
            result[key] = value
        }
        return result
    }
}
