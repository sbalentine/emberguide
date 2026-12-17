import Foundation

public enum WeightedActiveRatios {
    public static func ratios(totals: [String: [Double]], weights: [String: Double]) -> [String: Double] {
        var result: [String: Double] = [:]
        for (category, values) in totals {
            guard let weight = weights[category], weight > 0 else { continue }
            guard values.count >= 2, values.count % 2 == 0 else { continue }
            var earned = 0.0
            var possible = 0.0
            var index = 0
            while index + 1 < values.count {
                earned += values[index]
                possible += values[index + 1]
                index += 2
            }
            guard possible > 0 else { continue }
            result[category] = earned / possible
        }
        return result
    }
}
