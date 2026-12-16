import Foundation
public enum SparkSnapshotClock {
    public static func line(today: String, updated: String?) -> String {
        let refreshed = updated ?? "unknown"
        return "Today is \(today). Canvas data last refreshed \(refreshed)."
    }
}
