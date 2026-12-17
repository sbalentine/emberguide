import Foundation

public enum BadgeEarnedDates {
    public static func dates(group: String, goals: [Int], earned: [String: String]) -> [String?] {
        goals.map { goal in
            earned["\(group)-\(goal)"]
        }
    }
}
