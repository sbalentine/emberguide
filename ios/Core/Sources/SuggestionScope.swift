import Foundation
public enum SuggestionScope {
    public static func courses(visible: [Int], weighted: [Int], pending: [Int]) -> [Int] {
        let weightedSet = Set(weighted)
        let pendingSet = Set(pending)
        var seen = Set<Int>()
        var result: [Int] = []
        for identifier in visible where weightedSet.contains(identifier) && pendingSet.contains(identifier) {
            if seen.insert(identifier).inserted {
                result.append(identifier)
            }
        }
        return result
    }
}
