import Foundation
public enum ModuleScoreValues {
    public static func values(_ graded: Bool, _ score: Double?, _ possible: Double?, _ changedScore: Double?, _ changedPossible: Double?) -> [Double?]? {
        guard graded else { return nil }
        let finalScore = changedScore ?? score
        let finalPossible = changedPossible ?? possible
        guard finalScore != nil else { return nil }
        return [finalScore, finalPossible]
    }
}
