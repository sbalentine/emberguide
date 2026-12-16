import Foundation

public enum DigestCourseRankOrder {
    public static func ids(rows: [(Int, String, Double?, Bool)]) -> [Int] {
        let kept = rows.filter { $0.2 != nil || $0.3 }
        let sorted = kept.sorted { lhs, rhs in
            guard let leftValue = lhs.2 else { return false }
            guard let rightValue = rhs.2 else { return true }
            let leftRounded = leftValue.rounded(.toNearestOrAwayFromZero)
            let rightRounded = rightValue.rounded(.toNearestOrAwayFromZero)
            if leftRounded != rightRounded {
                return leftRounded > rightRounded
            }
            return lhs.1 < rhs.1
        }
        return sorted.map { $0.0 }
    }
}
