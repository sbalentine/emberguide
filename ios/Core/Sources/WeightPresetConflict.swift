import Foundation

public enum WeightPresetConflict {
    public static func conflicts(existing: [String], incoming: [String]) -> [Int] {
        var seen = Set<String>()
        for name in existing {
            seen.insert(normalized(name))
        }
        var collisions = [Int]()
        for (index, name) in incoming.enumerated() {
            let key = normalized(name)
            if seen.contains(key) {
                collisions.append(index)
            } else {
                seen.insert(key)
            }
        }
        return collisions
    }

    private static func normalized(_ value: String) -> String {
        value.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
    }
}
