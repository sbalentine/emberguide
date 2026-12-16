import Foundation

public enum ReviewNumericValidity {
    public static func valid(score: Double, possible: Double) -> Bool {
        guard score.isFinite, possible.isFinite else { return false }
        return possible > 0
    }
}
