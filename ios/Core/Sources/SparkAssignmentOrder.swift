import Foundation
public enum SparkAssignmentOrder {
    public static func indices(rows: [(Int?, String)]) -> [Int] {
        let ordered = rows.enumerated().sorted { lhs, rhs in
            let left = lhs.element
            let right = rhs.element
            let leftRank = left.0 == nil ? 1 : 0
            let rightRank = right.0 == nil ? 1 : 0
            if leftRank != rightRank { return leftRank < rightRank }
            let leftEpoch = left.0 ?? 0
            let rightEpoch = right.0 ?? 0
            if leftEpoch != rightEpoch { return leftEpoch < rightEpoch }
            if left.1 != right.1 { return left.1 < rhs.element.1 }
            return lhs.offset < rhs.offset
        }
        return ordered.map { $0.offset }
    }
}
