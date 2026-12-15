import Foundation
public enum CategoryMath {
    public static func percent(_ categories: [(earned: Double, possible: Double, weight: Double)]) -> Double? {
        var weightedSum = 0.0
        var totalWeight = 0.0

        for category in categories {
            guard category.weight > 0, category.possible > 0 else { continue }
            weightedSum += (category.earned / category.possible) * category.weight
            totalWeight += category.weight
        }

        guard totalWeight > 0 else { return nil }

        let percentage = (weightedSum / totalWeight) * 100
        return (percentage * 10).rounded() / 10
    }
}
