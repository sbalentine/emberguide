import Foundation
public enum GradeReplacementPreview {
    public static func percent(rows: [(Int, Double, Double)], edits: [Int: Double]) -> Double? {
        var earned = 0.0
        var possible = 0.0
        for (id, score, maxScore) in rows {
            earned += edits[id] ?? score
            possible += maxScore
        }
        guard possible > 0 else { return nil }
        let raw = earned / possible * 100
        return (raw * 10).rounded() / 10
    }
}
