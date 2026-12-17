import Foundation
public enum DigestReviewLine {
    public static func line(name: String, course: String, score: String, points: String, label: String) -> String {
        return "\(name) - \(course): \(score)/\(points) (\(label)) - Needs review"
    }
}
