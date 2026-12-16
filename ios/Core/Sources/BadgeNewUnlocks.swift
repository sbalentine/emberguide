import Foundation

public enum BadgeNewUnlocks {
    public static func ids(group: String, goals: [Int], value: Double, previous: [String]) -> [String] {
        let earned = Set(previous)
        var result: [String] = []
        var seen = Set<String>()
        for goal in goals {
            let id = "\(group)-\(goal)"
            if value >= Double(goal), !earned.contains(id), !seen.contains(id) {
                seen.insert(id)
                result.append(id)
            }
        }
        return result
    }
}
