import Foundation
public enum JournalGradeDiff {
    public static func types(old: [String: Double]?, new: [String: Double]) -> [String: String] {
        guard let previous = old else { return [:] }
        var result: [String: String] = [:]
        for (key, score) in new {
            if let previousScore = previous[key] {
                if previousScore != score {
                    result[key] = "grade_changed"
                }
            } else {
                result[key] = "grade_posted"
            }
        }
        return result
    }
}
