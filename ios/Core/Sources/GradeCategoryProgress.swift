import Foundation

public enum GradeCategoryProgress {
    public static func counts(ids: [String], graded: [Int], mapping: [Int: String]) -> [String: Int] {
        var result: [String: Int] = [:]
        for identifier in ids {
            result[identifier] = 0
        }
        var seen = Set<Int>()
        for assignment in graded {
            if seen.contains(assignment) { continue }
            seen.insert(assignment)
            if let category = mapping[assignment], result[category] != nil {
                result[category] = (result[category] ?? 0) + 1
            }
        }
        return result
    }
}
