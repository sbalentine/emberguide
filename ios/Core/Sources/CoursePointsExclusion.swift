import Foundation

public enum CoursePointsExclusion {
    public static func without(rows: [(Int, Double, Double)], excluded: [Int]) -> Double? {
        let kept = rows.filter { row in !excluded.contains(row.0) }
        let earned = kept.reduce(0.0) { partial, row in partial + row.1 }
        let possible = kept.reduce(0.0) { partial, row in partial + row.2 }
        guard possible > 0 else { return nil }
        return (earned / possible * 100 * 10).rounded() / 10
    }
}
