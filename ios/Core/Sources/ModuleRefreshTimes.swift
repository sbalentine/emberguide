import Foundation
public enum ModuleRefreshTimes {
    public static func merge(visible: [String], success: [String], prior: [String: Int], now: Int) -> [String: Int] {
        var merged: [String: Int] = [:]
        let successSet = Set(success)
        for id in visible {
            if successSet.contains(id) {
                merged[id] = now
            } else if let timestamp = prior[id] {
                merged[id] = timestamp
            }
        }
        return merged
    }
}
