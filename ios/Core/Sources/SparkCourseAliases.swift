import Foundation
public enum SparkCourseAliases {
    public static func merge(names: [String: String], aliases: [String: String]) -> [String: String] {
        var result = names
        for (key, value) in aliases {
            result[key] = value
        }
        return result
    }
}
