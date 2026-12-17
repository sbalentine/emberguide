import Foundation
public enum ClassificationCourses {
    public static func indices(ids: [String], visible: [String], weighted: [String]) -> [Int] {
        let visibleSet = Set(visible)
        let weightedSet = Set(weighted)
        var matches: [Int] = []
        for (index, identifier) in ids.enumerated() {
            if visibleSet.contains(identifier) && weightedSet.contains(identifier) {
                matches.append(index)
            }
        }
        return matches
    }
}
