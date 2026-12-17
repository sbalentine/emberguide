import Foundation

public enum PlannerClashingTimes {
    public static func slots(times: [Int?]) -> [Int] {
        var tally: [Int: Int] = [:]
        for entry in times {
            guard let minute = entry else { continue }
            tally[minute, default: 0] += 1
        }
        return tally.filter { $0.value > 1 }.keys.sorted()
    }
}
