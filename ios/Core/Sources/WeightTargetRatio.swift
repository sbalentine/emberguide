import Foundation

public enum WeightTargetRatio {
    public static func needed(target: Double, others: Double, weight: Double, total: Double) -> Double? {
        guard weight > 0, total > 0 else { return nil }
        let raw = (target - others) * total / weight
        return (raw * 10).rounded() / 10
    }
}
