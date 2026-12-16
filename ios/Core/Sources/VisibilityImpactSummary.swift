import Foundation

public enum VisibilityImpactSummary {
    public static func counts(ids: [Int], assignments: [Int], reviews: [Int], upcoming: [Int]) -> [Int] {
        let hidden = Set(ids)
        guard !hidden.isEmpty else { return [0, 0, 0] }
        func affected(_ items: [Int]) -> Int {
            var total = 0
            for item in items where hidden.contains(item) { total += 1 }
            return total
        }
        return [affected(assignments), affected(reviews), affected(upcoming)]
    }
}
