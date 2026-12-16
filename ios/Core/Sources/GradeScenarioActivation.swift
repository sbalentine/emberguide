import Foundation

public enum GradeScenarioActivation {
    public static func project(current: Double, active: Double, newWeight: Double, newPercent: Double) -> Double? {
        let denominator = active + newWeight
        guard denominator > 0 else { return nil }
        let blended = (current * active + newPercent * newWeight) / denominator
        return (blended * 10).rounded() / 10
    }
}
