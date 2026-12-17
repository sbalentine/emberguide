import Foundation

public enum SparkListProjection {
    public static func fields(record: [String: String], count: Int) -> [String: String] {
        var projected: [String: String] = [:]
        for key in ["id", "title", "created_at", "updated_at"] {
            if let value = record[key] {
                projected[key] = value
            }
        }
        projected["turn_count"] = String(count)
        return projected
    }
}
