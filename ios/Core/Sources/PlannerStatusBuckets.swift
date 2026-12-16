import Foundation
public enum PlannerStatusBuckets {
    public static func group(rows: [(Int, String)]) -> [String: [Int]] {
        var buckets: [String: [Int]] = [:]
        for (identifier, status) in rows {
            let bucket: String
            switch status {
            case "not-submitted":
                bucket = "pending"
            case "missing-status":
                bucket = "missing"
            default:
                bucket = "complete"
            }
            if buckets[bucket] == nil {
                buckets[bucket] = [Int]()
            }
            buckets[bucket]?.append(identifier)
        }
        return buckets
    }
}
