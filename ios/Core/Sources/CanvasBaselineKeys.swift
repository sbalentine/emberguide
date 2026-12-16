import Foundation
public enum CanvasBaselineKeys {
    public static func missing(keys: [String]) -> Bool {
        let baseline = ["canvas_score", "canvas_points_possible", "canvas_graded_at"]
        return baseline.contains { key in !keys.contains(key) }
    }
}
