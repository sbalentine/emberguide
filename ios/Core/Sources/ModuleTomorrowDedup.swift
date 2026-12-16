import Foundation

public enum ModuleTomorrowDedup {
    public static func ids(rows: [(Int, String)], knownIds: [Int], knownNames: [String]) -> [Int] {
        let knownIdSet = Set(knownIds)
        let knownNameSet = Set(knownNames.map { $0.trimmingCharacters(in: .whitespacesAndNewlines).lowercased() })
        var seenIds: [Int] = []
        var seenNames: Set<String> = []
        var result: [Int] = []
        for (identifier, title) in rows {
            let normalized = title.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
            if knownIdSet.contains(identifier) || knownNameSet.contains(normalized) { continue }
            if seenIds.contains(identifier) || seenNames.contains(normalized) { continue }
            seenIds.append(identifier)
            seenNames.insert(normalized)
            result.append(identifier)
        }
        return result
    }
}
