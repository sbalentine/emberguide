import Foundation
public enum VisibleDashboardCollections {
    public static func filterRows(groups: [String: [String]], hidden: [String]) -> [String: [String]] {
        guard !hidden.isEmpty else { return groups }
        let hiddenSet = Set(hidden)
        var result = groups
        for name in ["grades", "missing", "upcoming", "todo"] {
            result[name] = (groups[name] ?? []).filter { !hiddenSet.contains($0) }
        }
        return result
    }
}
