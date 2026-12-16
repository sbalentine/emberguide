import Foundation

public enum GradeTargetScore {
    public static func required(earned: Double, possible: Double, next: Double, target: Double) -> Double? {
        guard next > 0 else { return nil }
        let needed = (target / 100.0) * (possible + next) - earned
        return needed > 0 ? needed : 0
    }
}
