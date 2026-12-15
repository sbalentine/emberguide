import Foundation
public enum GradeReview {
    public static func label(_ score: Double, _ possible: Double) -> String? {
        guard possible > 0 else { return nil }
        let raw = score / possible * 100
        let rounded = (raw * 10).rounded() / 10
        if raw < 70 && rounded >= 70 {
            return "<70%"
        }
        return String(format: "%.1f%%", rounded)
    }
}
