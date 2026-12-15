import Foundation

public enum SchoolProgress {
    public static func counts(_ weekdays: [Bool], closed: Set<Int>, overrides: [Int: Bool], today: Int) -> [Int] {
        var total = 0
        var completed = 0
        for (index, isWeekday) in weekdays.enumerated() {
            let isSchoolDay: Bool
            if let override = overrides[index] {
                isSchoolDay = override
            } else {
                isSchoolDay = isWeekday && !closed.contains(index)
            }
            if isSchoolDay {
                total += 1
                if index < today {
                    completed += 1
                }
            }
        }
        return [completed, total - completed, total]
    }
}
