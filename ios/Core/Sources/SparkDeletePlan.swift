import Foundation
public enum SparkDeletePlan {
    public static func remaining(ids: [String], target: String, statuses: [String]) -> [String]? {
        guard ids.contains(target) else { return nil }
        guard !statuses.contains("pending") else { return nil }
        return ids.filter { $0 != target }
    }
}
