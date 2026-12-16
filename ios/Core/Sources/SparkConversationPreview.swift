import Foundation
public enum SparkConversationPreview {
    public static func snippet(rows: [(String, String, String)], limit: Int) -> String? {
        guard limit > 0 else { return "" }
        for row in rows.reversed() {
            let status = row.0
            if status == "completed" {
                return trimmed(row.2, limit)
            }
            if status == "pending" {
                return trimmed(row.1, limit)
            }
        }
        return nil
    }

    private static func trimmed(_ text: String, _ limit: Int) -> String {
        return String(text.trimmingCharacters(in: .whitespacesAndNewlines).prefix(limit))
    }
}
