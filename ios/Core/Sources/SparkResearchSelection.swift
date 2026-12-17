import Foundation
public enum SparkResearchSelection {
    public static func indices(turns: [(String, Bool)]) -> [Int] {
        var selected: [Int] = []
        for (index, turn) in turns.enumerated() {
            if turn.0 == "completed" && turn.1 {
                selected.append(index)
            }
        }
        return Array(selected.suffix(3))
    }
}
