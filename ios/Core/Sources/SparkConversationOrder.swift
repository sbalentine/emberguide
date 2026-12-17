import Foundation
public enum SparkConversationOrder {
    public static func indices(updated: [Int]) -> [Int] {
        updated.indices.sorted { lhs, rhs in
            if updated[lhs] != updated[rhs] {
                return updated[lhs] > updated[rhs]
            }
            return lhs > rhs
        }
    }
}
