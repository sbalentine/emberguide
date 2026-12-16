import Foundation

public enum ModuleSavedIndex {
    public static func map(items: [(String, String?)]) -> [String: String] {
        var saved: [String: String] = [:]
        for (id, content) in items {
            if let content = content {
                saved[id] = content
            }
        }
        return saved
    }
}
