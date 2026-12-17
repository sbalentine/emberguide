import Foundation
public enum WeightedTrendFilter {
    public static func indices(categories: [String?], known: [String]) -> [Int] {
        let allowed = Set(known)
        var result: [Int] = []
        result.reserveCapacity(categories.count)
        for (index, category) in categories.enumerated() {
            if let category = category, allowed.contains(category) {
                result.append(index)
            }
        }
        return result
    }
}
