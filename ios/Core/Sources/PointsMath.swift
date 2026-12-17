import Foundation
public enum PointsMath {
    public static func percent(_ earned: Double?, _ possible: Double?) -> Double? {
        guard let earned = earned, let possible = possible else { return nil }
        guard possible > 0 else { return nil }
        let raw = (earned / possible) * 100
        return (raw * 10).rounded() / 10
    }
}
