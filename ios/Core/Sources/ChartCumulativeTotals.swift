import Foundation
public enum ChartCumulativeTotals {
    public static func values(rows: [(Double, Double)]) -> [[Double]] {
        var earned = 0.0
        var possible = 0.0
        var totals: [[Double]] = []
        for (score, points) in rows {
            earned += score
            possible += points
            if possible > 0 {
                totals.append([earned, possible])
            }
        }
        return totals
    }
}
