import Foundation

public enum SparkHistorySchema {
    public static let targetVersion = 2

    public static func valid(version: Int, conversationMap: Bool, hasContexts: Bool) -> Bool {
        guard version == targetVersion else { return false }
        guard conversationMap else { return false }
        if hasContexts { return false }
        return true
    }
}
