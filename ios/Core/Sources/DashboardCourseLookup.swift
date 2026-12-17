import Foundation

public enum DashboardCourseLookup {
    public static func names(rows: [(Int, String)]) -> [String: String] {
        var lookup: [String: String] = [:]
        for row in rows {
            lookup[String(row.0)] = row.1
        }
        return lookup
    }
}
