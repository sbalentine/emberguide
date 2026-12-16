import Foundation

public enum GradeOverrideProjection {
    public static func values(score: Double, possible: Double, edited: Double?, denominator: Double?) -> [Double] {
        let effectiveScore = edited ?? score
        let effectiveDenominator = denominator ?? possible
        return [effectiveScore, effectiveDenominator, score, possible]
    }
}
