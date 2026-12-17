import Foundation
public enum PlannerCommentByCourse {
    public static func counts(rows: [(Int, Int, Bool)]) -> [Int: Int] {
        var seen: [Int: Set<Int>] = [:]
        for row in rows {
            let course = row.0
            let assignment = row.1
            let unread = row.2
            guard unread else { continue }
            var bucket = seen[course] ?? Set<Int>()
            bucket.insert(assignment)
            seen[course] = bucket
        }
        var tally: [Int: Int] = [:]
        for (course, assignments) in seen {
            tally[course] = assignments.count
        }
        return tally
    }
}
