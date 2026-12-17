import Foundation

public enum ReviewCourseCounts {
    public static func counts(rows: [(Int, Int, Bool)], hidden: [Int]) -> [Int: Int] {
        var result: [Int: Int] = [:]
        for (course, _, reviewed) in rows where !reviewed && !hidden.contains(course) {
            result[course, default: 0] += 1
        }
        return result
    }
}
