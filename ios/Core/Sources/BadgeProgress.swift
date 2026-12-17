import Foundation
public enum BadgeProgress {
    public static func values(_ completed: Int, total: Int, goals: [Int]) -> [Double] {
        let value = total > 0 ? Double(completed) * 100.0 / Double(total) : 0.0
        return goals.map { min(value, Double($0)) }
    }
}
