import Foundation

public enum SparkRestartRecovery {
    public static func recover(statuses: [String]) -> [String] {
        return statuses.map { status in
            status == "pending" ? "interrupted" : status
        }
    }
}
