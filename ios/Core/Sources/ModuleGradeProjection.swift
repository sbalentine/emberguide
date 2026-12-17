import Foundation
public enum ModuleGradeProjection {
    public static func pair(graded: Bool, score: Double?, points: Double?, overrideScore: Double?, overridePoints: Double?) -> [Double?]? {
        guard graded else { return nil }
        let effectiveScore = overrideScore ?? score
        let effectivePoints = overridePoints ?? points
        guard effectiveScore != nil else { return nil }
        return [effectiveScore, effectivePoints]
    }
}
