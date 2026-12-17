import Foundation
public enum SchoolDayNextMilestone {
    public static func day(days: [Int], percent: Int) -> Int? {
        guard !days.isEmpty else { return nil }
        guard (1...100).contains(percent) else { return nil }
        let total = days.count
        let numerator = total * percent
        let required = (numerator + 99) / 100
        guard required >= 1, required <= total else { return nil }
        return days[required - 1]
    }
}
