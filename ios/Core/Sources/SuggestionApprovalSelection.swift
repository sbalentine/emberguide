import Foundation
public enum SuggestionApprovalSelection {
    public static func approved(order: [Int], choices: [Int: String], selected: [Int]) -> [Int] {
        let selectedSet = Set(selected)
        var seen = Set<Int>()
        var result: [Int] = []
        for identifier in order {
            guard choices[identifier] != nil, selectedSet.contains(identifier) else { continue }
            guard !seen.contains(identifier) else { continue }
            seen.insert(identifier)
            result.append(identifier)
        }
        return result
    }
}
