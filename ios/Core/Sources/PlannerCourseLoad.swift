import Foundation

public enum PlannerCourseLoad {
    public static func counts(rows: [(Int, Int, Int?)], day: Int) -> [Int: Int] {
        var grouped: [Int: Set<Int>] = [:]
        for row in rows where row.2 == day {
            grouped[row.0, default: []].insert(row.1)
        }
        var result: [Int: Int] = [:]
        for (course, assignments) in grouped {
            result[course] = assignments.count
        }
        return result
    }
}
