import Foundation

public enum SchoolDayRoster {
    public static func days(weekdays: [Bool], closures: [Int], overrides: [Int: Bool]) -> [Int] {
        var selected: [Int] = []
        guard !weekdays.isEmpty else { return selected }
        let lastIndex = weekdays.count - 1
        var index = 0
        while index <= lastIndex {
            let isSchool: Bool
            if let override = overrides[index] {
                isSchool = override
            } else {
                isSchool = weekdays[index] && !closures.contains(index)
            }
            if isSchool {
                selected.append(index)
            }
            index += 1
        }
        return selected
    }
}
