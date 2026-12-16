import Foundation

public enum LinkedPageIndex {
    public static func merge(known: [(String, String)], week: [(String, String)]) -> [String: String] {
        var resolved: [String: String] = [:]
        for (path, token) in known + week where !path.isEmpty && !token.isEmpty {
            resolved[path] = token
        }
        return resolved
    }
}
