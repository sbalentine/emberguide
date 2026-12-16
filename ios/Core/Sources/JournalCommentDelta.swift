import Foundation

public enum JournalCommentDelta {
    public static func added(before: [Int: [Int]], after: [Int: [Int]]) -> [Int: [Int]] {
        var result: [Int: [Int]] = [:]
        for (key, newIDs) in after {
            guard let oldIDs = before[key] else { continue }
            let addedIDs = newIDs.filter { candidate in !oldIDs.contains(candidate) }
            if !addedIDs.isEmpty {
                result[key] = addedIDs
            }
        }
        return result
    }
}
