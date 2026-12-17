import Foundation
public enum FeedEventOverlay {
    public static func fields(base: [String: String], changes: [String: String?]) -> [String: String] {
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
