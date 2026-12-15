import Foundation

public enum GroupSummary {
    public static func summary(_ items: [Bool?]) -> String {
        let assignments = items.filter { $0 != nil }
        let noun = items.count == 1 ? "item" : "items"
        let summary = "\(items.count) \(noun)"
        guard !assignments.isEmpty else { return summary }
        let done = assignments.filter { $0 == true }.count
        return "\(summary) · \(done) of \(assignments.count) assignments done"
    }
}
