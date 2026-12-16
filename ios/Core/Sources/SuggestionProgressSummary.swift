import Foundation
public enum SuggestionProgressSummary {
    public static func counts(batches: [[Int]], applied: [Int]) -> [Int] {
        var attempted: Set<Int> = []
        for batch in batches {
            for identifier in batch {
                attempted.insert(identifier)
            }
        }
        var matched: Set<Int> = []
        for identifier in applied where attempted.contains(identifier) {
            matched.insert(identifier)
        }
        return [attempted.count, matched.count, attempted.count - matched.count]
    }
}
