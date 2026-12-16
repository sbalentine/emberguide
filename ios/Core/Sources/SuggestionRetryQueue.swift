import Foundation
public enum SuggestionRetryQueue {
    public static func remaining(original: [String], saved: [String], visible: [String]) -> [String] {
        let savedSet = Set(saved)
        let visibleSet = Set(visible)
        var seen = Set<String>()
        var result: [String] = []
        for id in original where visibleSet.contains(id) && !savedSet.contains(id) && seen.insert(id).inserted {
            result.append(id)
        }
        return result
    }
}
