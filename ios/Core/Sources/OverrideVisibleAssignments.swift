import Foundation

public enum OverrideVisibleAssignments {
    public static func ids(rows: [(Int, Int)], hiddenClasses: [Int], hiddenItems: [Int]) -> [Int] {
        let hiddenClassSet = Set(hiddenClasses)
        let hiddenItemSet = Set(hiddenItems)
        var result: [Int] = []
        var seen: Set<Int> = []
        for (classID, itemID) in rows {
            if hiddenClassSet.contains(classID) || hiddenItemSet.contains(itemID) {
                continue
            }
            if seen.insert(itemID).inserted {
                result.append(itemID)
            }
        }
        return result
    }
}
