import Foundation
public enum GradeCategoryBudget {
    public static func accepts(mode: String, weights: [Double]) -> Bool {
        var total = 0.0
        for weight in weights {
            if weight < 0 || weight > 100 {
                return false
            }
            total += weight
        }
        if total > 100.000001 {
            return false
        }
        if mode != "points" && total <= 0 {
            return false
        }
        return true
    }
}
