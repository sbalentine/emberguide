import Foundation
public enum SubmissionScoreText {
    public static func text(score: String, points: Double?, formatted: String) -> String {
        if let points = points, points > 0 {
            return "\(score)/\(formatted)"
        }
        return score
    }
}
