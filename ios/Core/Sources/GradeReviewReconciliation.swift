import Foundation

public enum GradeReviewReconciliation {
    public static func merge(old: [String: String], current: [String: String], low: [String], removed: [String]) -> [String: String] {
        var state = old
        for key in removed { state.removeValue(forKey: key) }
        let tracked = Set(low)
        for (key, value) in current where state[key] != nil || tracked.contains(key) {
            state[key] = value
        }
        return state
    }
}
