import Foundation

public enum SparkRestartMessage {
    public static let message = "Spark restarted before this answer finished. Ask your question again."

    public static func recover(turn: [String: String]) -> [String: String] {
        var result = turn
        if result["status"] == "pending" {
            result["status"] = "interrupted"
            result["error"] = message
        }
        return result
    }
}
