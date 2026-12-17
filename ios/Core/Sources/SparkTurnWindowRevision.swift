import Foundation
public enum SparkTurnWindowRevision {
    public static func indices(states: [String], budget: Int) -> [Int] {
        var remaining = budget
        var selected: [Int] = []
        var index = states.count - 1
        while index >= 0 {
            let state = states[index]
            if state == "completed" || state == "pending" {
                let cost = state == "completed" ? 2 : 1
                if cost > remaining { break }
                remaining -= cost
                selected.append(index)
            }
            index -= 1
        }
        return selected.reversed()
    }
}
