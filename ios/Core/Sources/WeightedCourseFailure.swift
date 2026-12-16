import Foundation

public enum WeightedCourseFailure {
    public static func message(rows: [(Double, Double)]) -> String? {
        var activeCount = 0
        for (weight, points) in rows where weight > 0 && points > 0 {
            activeCount += 1
        }
        return activeCount == 0 ? "No graded work in a positive-weight category yet." : nil
    }
}
