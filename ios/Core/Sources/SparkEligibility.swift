import Foundation

public enum SparkEligibility {
    public static func eligible(_ locked: Bool, _ state: String?, _ score: Double?, _ excused: Bool) -> Bool {
        return SparkAssignmentReason.reason(locked: locked, state: state ?? "", score: score, excused: excused) == nil
    }
}
