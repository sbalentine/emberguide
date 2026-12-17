import Foundation
public enum CategoryBulkMatch {
    public static func matches(names: [Int: String], query: String, mapped: [Int]) -> [Int] {
        let needle = query.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        guard !needle.isEmpty else { return [] }
        let excluded = Set(mapped)
        var hits: [Int] = []
        for (identifier, title) in names where !excluded.contains(identifier) && title.lowercased().contains(needle) {
            hits.append(identifier)
        }
        return hits.sorted()
    }
}
