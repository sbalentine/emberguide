import Foundation
public enum BadgeAwards {
    public static func updated(_ earned: [String: String], group: String, goals: [Int], value: Double, today: String) -> [String: String] {
        var result = earned
        for goal in goals {
            let id = "\(group)-\(goal)"
            if value >= Double(goal) && result[id] == nil {
                result[id] = today
            }
        }
        return result
    }
}
