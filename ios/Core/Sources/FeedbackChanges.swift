import Foundation
public enum FeedbackChanges {
    public static func indices(previous: [String]?, current: [String]) -> [Int] {
        guard let previous = previous else { return [] }
        let known = Set(previous)
        var result: [Int] = []
        for (index, key) in current.enumerated() where !known.contains(key) {
            result.append(index)
        }
        return result
    }
}
