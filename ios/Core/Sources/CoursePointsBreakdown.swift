import Foundation
public enum CoursePointsBreakdown {
    public static func totals(rows: [(Double, Double)]) -> [String: Double] {
        var earned: Double = 0
        var possible: Double = 0
        for row in rows {
            earned += row.0
            possible += row.1
        }
        return ["earned": earned, "possible": possible]
    }
}
