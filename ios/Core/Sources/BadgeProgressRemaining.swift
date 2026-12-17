import Foundation

public enum BadgeProgressRemaining {
    public static func next(goals: [Int], value: Int, earned: [Int]) -> Int? {
        var best: Int?
        for goal in goals {
            guard goal > value else { continue }
            if earned.contains(goal) { continue }
            if best == nil || goal < best! {
                best = goal
            }
        }
        return best
    }
}
