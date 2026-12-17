import Foundation

public enum SparkTurnCounts {
    public static func counts(states: [String]) -> [Int] {
        var tally = [0, 0, 0]
        for state in states {
            switch state {
            case "completed":
                tally[0] += 1
            case "pending":
                tally[1] += 1
            case "interrupted":
                tally[2] += 1
            default:
                break
            }
        }
        return tally
    }
}
