import Foundation
public enum ModuleScoreSums {
    public static func totals(rows: [(Double?, Double?)]) -> [Double] {
        var earned = 0.0
        var possible = 0.0
        for row in rows {
            guard let score = row.0, let points = row.1, points > 0 else { continue }
            earned += score
            possible += points
        }
        return [earned, possible]
    }
}
