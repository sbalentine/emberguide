import Foundation
public enum CategoryEdits {
    public static func merged(_ old: [String: String], updates: [String: String], allowed: Set<String>) -> [String: String]? {
        var result: [String: String] = [:]
        for (key, value) in old where allowed.contains(value) {
            result[key] = value
        }
        for (key, value) in updates {
            if value.isEmpty {
                result.removeValue(forKey: key)
            } else if allowed.contains(value) {
                result[key] = value
            } else {
                return nil
            }
        }
        return result
    }
}
