import Foundation

public enum PlannerDueCountdown {
    public static func minutes(due: [Int: Int], now: Int, window: Int) -> [Int: Int] {
        var remaining: [Int: Int] = [:]
        for (assignment, deadline) in due {
            let delta = deadline - now
            if delta >= 0, delta <= window {
                remaining[assignment] = delta
            }
        }
        return remaining
    }
}
