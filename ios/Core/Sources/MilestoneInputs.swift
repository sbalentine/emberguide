import Foundation
public enum MilestoneInputs {
    public static func values(streaks: [String: Double], graded: Int, completed: Int, total: Int) -> [String: Double] {
        var merged = streaks
        merged["graded_assignments"] = Double(graded)
        merged["school_year"] = total > 0 ? Double(completed) * 100.0 / Double(total) : 0.0
        return merged
    }
}
