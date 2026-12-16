import Foundation

public enum RestoreRefreshMetadata {
    public static func patch(old: [String: String], included: Bool, parsed: String?) -> [String: String] {
        guard included else { return old }
        var result = old
        result.removeValue(forKey: "last_refresh_error")
        if let parsed {
            result["last_successful_update"] = parsed
        } else {
            result.removeValue(forKey: "last_successful_update")
        }
        return result
    }
}
