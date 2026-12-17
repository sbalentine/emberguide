import Foundation
public enum ClassificationPartition {
    public static func groups(keys: [String], assigned: [String: String]) -> [[String]] {
        var seen = Set<String>()
        var uniqueKeys = [String]()
        for key in keys where seen.insert(key).inserted {
            uniqueKeys.append(key)
        }
        var categorized = [String]()
        var candidates = [String]()
        for key in uniqueKeys {
            if assigned[key] != nil {
                categorized.append(key)
            } else {
                candidates.append(key)
            }
        }
        return [categorized, candidates]
    }
}
