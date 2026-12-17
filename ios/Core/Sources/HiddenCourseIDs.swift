import Foundation

public enum HiddenCourseIDs {
    /// Mirrors the Ruby persistence transform: stringify, unique, lexical sort.
    /// Pure value transformation - no filesystem access, no side effects.
    public static func sortedIDs(_ ids: [String]) -> [String] {
        var seen = Set<String>()
        var unique: [String] = []
        unique.reserveCapacity(ids.count)
        for id in ids where seen.insert(id).inserted {
            unique.append(id)
        }
        return unique.sorted { $0 < $1 }
    }
}
