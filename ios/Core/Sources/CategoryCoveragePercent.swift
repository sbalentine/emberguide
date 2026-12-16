import Foundation

public enum CategoryCoveragePercent {
    public static func percent(graded: [Int], assigned: [Int: String], active: [String]) -> Double? {
        let uniqueIDs = Set(graded)
        guard !uniqueIDs.isEmpty else { return nil }
        let activeSet = Set(active)
        var matched = 0
        for identifier in uniqueIDs {
            if let category = assigned[identifier], activeSet.contains(category) {
                matched += 1
            }
        }
        let raw = Double(matched) / Double(uniqueIDs.count) * 100.0
        return (raw * 10.0).rounded() / 10.0
    }
}
