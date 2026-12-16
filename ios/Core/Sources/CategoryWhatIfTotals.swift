import Foundation

public enum CategoryWhatIfTotals {
    public static func apply(totals: [String: [Double]], category: String, score: Double, possible: Double) -> [String: [Double]] {
        var updated = totals
        let existing = updated[category] ?? [0.0, 0.0]
        let priorScore = existing.count > 0 ? existing[0] : 0.0
        let priorPossible = existing.count > 1 ? existing[1] : 0.0
        updated[category] = [priorScore + score, priorPossible + possible]
        return updated
    }
}
