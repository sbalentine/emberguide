import Foundation
public enum WeightedSeries {
    public static func values(_ rows: [(category: String, earned: Double, possible: Double)], weights: [String: Double]) -> [Double] {
        var earned: [String: Double] = [:]
        var possible: [String: Double] = [:]
        var points: [Double] = []
        for row in rows {
            guard row.possible >= 0, weights[row.category] != nil else { continue }
            earned[row.category, default: 0] += row.earned
            possible[row.category, default: 0] += row.possible
            var total = 0.0
            var span = 0.0
            for (name, w) in weights where w > 0 {
                guard let p = possible[name], p > 0 else { continue }
                total += (earned[name] ?? 0) / p * w
                span += w
            }
            if span > 0 {
                points.append(((total / span) * 1000).rounded() / 10)
            }
        }
        return points
    }
}
