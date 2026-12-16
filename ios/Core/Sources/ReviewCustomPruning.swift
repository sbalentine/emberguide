import Foundation
public enum ReviewCustomPruning {
    public static func remove(ids: [String], custom: [String]) -> [String] {
        let prefix = "custom-"
        return ids.filter { id in
            guard id.hasPrefix(prefix) else { return false }
            let suffix = String(id.dropFirst(prefix.count))
            return !custom.contains(suffix)
        }
    }
}
