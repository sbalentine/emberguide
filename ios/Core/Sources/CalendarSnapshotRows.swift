import Foundation
public enum CalendarSnapshotRows {
    public static func events(feed: String, cached: String?, prior: [String], fresh: [String]?) -> [String] {
        guard !feed.isEmpty else { return [] }
        if let fresh {
            return fresh
        }
        guard let cached, cached == feed else { return [] }
        return prior
    }
}
