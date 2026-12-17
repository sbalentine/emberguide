import Foundation

public enum FeedGradePayload {
    public static func payload(previous: Double?, score: Double?, possible: Double?) -> [String: Double]? {
        guard let currentScore = score else { return nil }
        var fields: [String: Double] = ["score": currentScore]
        if let priorScore = previous {
            if priorScore == currentScore { return nil }
            fields["previous_score"] = priorScore
        }
        if let possiblePoints = possible {
            fields["points_possible"] = possiblePoints
        }
        return fields
    }
}
