import Foundation
public enum SparkAssessmentOrder {
    public static func indices(ranks: [Int]) -> [Int] {
        return ranks.enumerated()
            .sorted { lhs, rhs in
                if lhs.element != rhs.element {
                    return lhs.element < rhs.element
                }
                return lhs.offset < rhs.offset
            }
            .map { $0.offset }
    }
}
