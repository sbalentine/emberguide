import Foundation

public enum GradeContributionPoints {
    public static func points(earned: Double, possible: Double, weight: Double, active: Double) -> Double? {
        guard possible > 0, weight > 0, active > 0 else { return nil }
        return (earned / possible) * (weight / active) * 100
    }
}
