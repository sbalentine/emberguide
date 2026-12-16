import Foundation
public enum AssignmentFormUpdates {
    public static func extract(_ query: [String: String], fields: [String: String]) -> [String: String] {
        var updates: [String: String] = [:]
        for (assignmentKey, field) in fields {
            if let category = query[field] {
                updates[assignmentKey] = category
            }
        }
        return updates
    }
}
