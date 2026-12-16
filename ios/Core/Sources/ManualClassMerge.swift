import Foundation
public enum ManualClassMerge {
    public static func merge(existing: [String: String], manual: [String: String]) -> [String: String] {
        var combined = existing
        for (identifier, name) in manual {
            combined["manual-" + identifier] = name
        }
        return combined
    }
}
