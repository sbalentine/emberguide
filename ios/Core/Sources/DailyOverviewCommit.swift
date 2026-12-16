import Foundation
public enum DailyOverviewCommit {
    public static func result(state: [String: String], error: String?, overview: String, now: String, updated: String?) -> [String: String] {
        var committed = state
        if let errorValue = error {
            committed["error"] = errorValue
            return committed
        }
        committed["overview"] = overview
        committed["generated_at"] = now
        if let updatedValue = updated {
            committed["canvas_updated_at"] = updatedValue
        } else {
            committed.removeValue(forKey: "canvas_updated_at")
        }
        committed.removeValue(forKey: "error")
        return committed
    }
}
