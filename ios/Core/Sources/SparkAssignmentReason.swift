import Foundation

public enum SparkAssignmentReason {
    public static func reason(locked: Bool, state: String, score: Double?, excused: Bool) -> String? {
        if locked {
            return "locked"
        }
        if state == "graded" || score != nil {
            return "graded"
        }
        if excused {
            return "excused"
        }
        return nil
    }
}
