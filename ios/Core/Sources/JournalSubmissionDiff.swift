import Foundation
public enum JournalSubmissionDiff {
    public static func submitted(old: [Int: Bool], new: [Int: Bool]) -> [Int] {
        var transitioned: [Int] = []
        for (identifier, complete) in new {
            guard let previous = old[identifier] else { continue }
            if complete && !previous {
                transitioned.append(identifier)
            }
        }
        return transitioned.sorted()
    }
}
