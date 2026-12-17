import Foundation
public enum GradeReviewChangeSet {
    public static func changed(old: [String: [String: String]], new: [String: [String: String]]) -> [String] {
        var keys = Set<String>()
        for key in old.keys { keys.insert(key) }
        for key in new.keys { keys.insert(key) }
        var result = [String]()
        for key in keys {
            if old[key] != new[key] {
                result.append(key)
            }
        }
        return result.sorted()
    }
}
