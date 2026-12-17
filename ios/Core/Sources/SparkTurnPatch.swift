import Foundation
public enum SparkTurnPatch {
    public static func merge(turn: [String: String], changes: [String: String], stamp: String) -> [String: String] {
        var merged = turn
        for (key, value) in changes {
            merged[key] = value
        }
        merged["updated_at"] = stamp
        return merged
    }
}
