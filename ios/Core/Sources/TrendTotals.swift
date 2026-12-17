import Foundation

public enum TrendTotals {
    public static func running(_ rows: [(Double?, Double?)]) -> [Double] {
        var earned = 0.0
        var possible = 0.0
        var points = [Double]()

        for (score, pointsPossible) in rows {
            guard let score = score, let pointsPossible = pointsPossible else {
                continue
            }
            if pointsPossible < 0 {
                continue
            }

            earned += score
            possible += pointsPossible

            guard possible > 0 else {
                continue
            }

            let percentage = (earned / possible) * 100
            points.append((percentage * 10).rounded() / 10)
        }

        return points
    }
}
