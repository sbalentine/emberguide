import Foundation
public enum CalendarFallback {
    public static func status(feed: String, cached: String?, failed: Bool) -> String {
        if feed.isEmpty {
            return "not_configured"
        }
        if failed {
            if let cachedFeed = cached, cachedFeed == feed {
                return "stale"
            }
            return "unavailable"
        }
        return "fresh"
    }
}
