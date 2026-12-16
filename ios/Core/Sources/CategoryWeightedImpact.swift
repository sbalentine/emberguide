import Foundation

public enum CategoryWeightedImpact {
    public static func delta(old: Double, new: Double, weight: Double, active: Double) -> Double? {
        guard active > 0 else { return nil }
        let raw = (new - old) * weight / active
        return (raw * 10).rounded() / 10
    }
}
