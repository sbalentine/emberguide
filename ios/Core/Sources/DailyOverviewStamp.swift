import Foundation
public enum DailyOverviewStamp {
    public static func merge(overview: [String: String], generated: String, refreshed: String?) -> [String: String] {
        var result = overview
        result["generated_at"] = generated
        if let refreshed = refreshed {
            result["canvas_updated_at"] = refreshed
        } else {
            result.removeValue(forKey: "canvas_updated_at")
        }
        return result
    }
}
