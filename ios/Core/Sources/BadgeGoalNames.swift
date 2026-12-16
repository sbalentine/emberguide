import Foundation

public enum BadgeGoalNames {
    public static func names(group: String, goals: [Int], titles: [String]) -> [String: String] {
        var result = [String: String]()
        let limit = goals.count < titles.count ? goals.count : titles.count
        var index = 0
        while index < limit {
            let goal = goals[index]
            let id = "\(group)-\(goal)"
            result[id] = titles[index]
            index += 1
        }
        return result
    }
}
