import Foundation

public enum SchoolDayCounts {
    public static func summary(days: [Int], today: Int) -> [Int] {
        let total = days.count
        var completed = 0
        for day in days where day < today {
            completed += 1
        }
        return [completed, total - completed, total]
    }
}
