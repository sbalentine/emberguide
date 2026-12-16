import Foundation
public enum SparkSubjectMerge {
    public static func update(saved: [String: String], title: String?, failure: String) -> [String: String] {
        var result = saved
        if let source = result["title_source"], source == "ai" || source == "manual" {
            return result
        }
        if let title = title {
            result["title"] = title
            result["title_source"] = "ai"
            result.removeValue(forKey: "title_error")
        } else {
            result["title_error"] = failure
        }
        return result
    }
}
