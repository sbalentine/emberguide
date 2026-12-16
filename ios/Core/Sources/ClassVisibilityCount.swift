import Foundation

public enum ClassVisibilityCount {
    public static func hiddenCount(active: [Int], hidden: [Int]) -> Int {
        let hiddenSet = Set(hidden)
        let uniqueActive = Set(active)
        var count = 0
        for identifier in uniqueActive where hiddenSet.contains(identifier) {
            count += 1
        }
        return count
    }
}
