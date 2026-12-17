import Foundation

public enum CourseAliasCollisions {
    public static func duplicates(original: [String: String], aliases: [String: String]) -> [String] {
        var effective: [String: String] = original
        for (id, name) in aliases {
            effective[id] = name
        }
        var buckets: [String: [String]] = [:]
        for (id, name) in effective {
            let key = name.lowercased()
            buckets[key, default: []].append(id)
        }
        var result: [String] = []
        for (_, ids) in buckets where ids.count > 1 {
            result.append(contentsOf: ids)
        }
        return result.sorted()
    }
}
