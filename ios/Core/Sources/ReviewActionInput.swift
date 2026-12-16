import Foundation

public enum ReviewActionInput {
    public static func error(value: String, score: Double?, points: Double?) -> String? {
        guard value == "true" || value == "false" else {
            return "Choose whether the grade has been reviewed."
        }
        guard let score = score, let points = points else {
            return "A valid grade is required. Reload the dashboard and try again."
        }
        guard score.isFinite, points.isFinite, points > 0 else {
            return "A valid grade is required. Reload the dashboard and try again."
        }
        return nil
    }
}
