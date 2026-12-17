import Foundation
public enum CategoryReassignmentImpact {
    public static func affected(mapping: [Int: String], removed: [String], graded: [Int]) -> [Int] {
        let removedSet = Set(removed)
        var seen = Set<Int>()
        var result: [Int] = []
        for id in graded {
            guard let category = mapping[id], removedSet.contains(category), !seen.contains(id) else { continue }
            seen.insert(id)
            result.append(id)
        }
        return result
    }
}
