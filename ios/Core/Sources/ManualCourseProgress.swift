import Foundation

public enum ManualCourseProgress {
    public static func counts(rows: [(String, Bool)]) -> [String: [Int]] {
        var result: [String: [Int]] = [:]
        for (course, completed) in rows {
            if result[course] == nil {
                result[course] = [0, 0]
            }
            result[course]![1] += 1
            if completed {
                result[course]![0] += 1
            }
        }
        return result
    }
}
