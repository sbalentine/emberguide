import Foundation
public enum GradingTotals {
    public static func sum(rows: [(Double?, Double?)]) -> [Double] {
        var earned = 0.0
        var possible = 0.0
        for row in rows {
            earned += row.0 ?? 0.0
            possible += row.1 ?? 0.0
        }
        return [earned, possible]
    }
}
