import Foundation

public enum DashboardTodoSelection {
    public static func indices(types: [String?]) -> [Int] {
        var matches: [Int] = []
        for (position, entry) in types.enumerated() {
            if entry == "planner_note" {
                matches.append(position)
            }
        }
        return matches
    }
}
