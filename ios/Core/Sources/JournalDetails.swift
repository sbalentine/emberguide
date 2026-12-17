import Foundation

public enum JournalDetails {
    public static func merge(base: [String: String], changes: [String: String?]) -> [String: String] {
        var result = base
        for (key, value) in changes {
            if let value = value {
                result[key] = value
            } else {
                result.removeValue(forKey: key)
            }
        }
        return result
    }
}
