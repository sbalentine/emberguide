import Foundation

public enum SparkPendingConversationIDs {
    public static func busy(states: [String: [String]]) -> [String] {
        return states
            .filter { $0.value.contains("pending") }
            .map { $0.key }
            .sorted()
    }
}
