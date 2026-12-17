import Foundation
public enum ClosureEventRecord {
    public static func record(day: String, label: String?) -> [String: String] {
        return [
            "title": label ?? "No school",
            "start_date": day,
            "end_date": day,
            "description": "No school. Added in Calendar settings.",
            "location": ""
        ]
    }
}
