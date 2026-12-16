import Foundation

public enum SparkIdleGuard {
    public static func message(statuses: [String]) -> String? {
        let busy = "Spark is still answering in this conversation. Wait for it to finish."
        return statuses.contains("pending") ? busy : nil
    }
}
