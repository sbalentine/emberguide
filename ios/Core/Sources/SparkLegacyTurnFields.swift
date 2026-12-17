import Foundation

public enum SparkLegacyTurnFields {
    private static let forbidden: Set<String> = [
        "context_id",
        "context_clock",
        "context_data_updated_at"
    ]

    public static func valid(keys: [String]) -> Bool {
        for key in keys where forbidden.contains(key) {
            return false
        }
        return true
    }
}
