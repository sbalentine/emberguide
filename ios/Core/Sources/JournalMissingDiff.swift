import Foundation
public enum JournalMissingDiff {
    public static func changes(old: [Int]?, new: [Int]) -> [Int: String] {
        guard let previous = old else { return [:] }
        let previousIDs = Set(previous)
        let currentIDs = Set(new)
        var result: [Int: String] = [:]
        for identifier in currentIDs where !previousIDs.contains(identifier) {
            result[identifier] = "assignment_missing"
        }
        for identifier in previousIDs where !currentIDs.contains(identifier) {
            result[identifier] = "assignment_no_longer_missing"
        }
        return result
    }
}
