import Foundation

public enum SparkTurnValidation {
    private static let allowedStatuses: Set<String> = ["pending", "completed", "failed", "interrupted"]

    public static func valid(ids: [String], statuses: [String]) -> Bool {
        guard ids.count == statuses.count else { return false }
        guard Set(ids).count == ids.count else { return false }
        for status in statuses where !allowedStatuses.contains(status) {
            return false
        }
        return true
    }
}
