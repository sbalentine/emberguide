import Foundation
public enum ClosureTitles {
    public static func titles(_ overrides: [String: String], labels: [String: String]) -> [String: String] {
        var result: [String: String] = [:]
        for (day, kind) in overrides {
            guard kind == "no_school" else { continue }
            result[day] = labels[day] ?? "No school"
        }
        return result
    }
}
