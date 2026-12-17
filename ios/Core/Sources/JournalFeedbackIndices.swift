import Foundation
public enum JournalFeedbackIndices {
    public static func indices(previous: [String]?, current: [String]) -> [Int] {
        guard let previous = previous else { return [] }
        let known = Set(previous)
        var result: [Int] = []
        for (index, identifier) in current.enumerated() where !known.contains(identifier) {
            result.append(index)
        }
        return result
    }
}
