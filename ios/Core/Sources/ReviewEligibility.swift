import Foundation

public enum ReviewEligibility {
    public static func needsReview(score: Double?, possible: Double?, excused: Bool, omitted: Bool) -> Bool {
        if excused || omitted { return false }
        guard let score = score, let possible = possible else { return false }
        guard score.isFinite, possible.isFinite, possible > 0 else { return false }
        return (score / possible) * 100 < 70
    }
}
