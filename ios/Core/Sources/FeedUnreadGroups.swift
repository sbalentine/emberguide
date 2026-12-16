import Foundation

public enum FeedUnreadGroups {
    public static func counts(rows: [(Int, String)], after: Int?) -> [String: Int] {
        var tally: [String: Int] = [:]
        for (identifier, type) in rows {
            if let cursor = after, identifier <= cursor { continue }
            tally[type, default: 0] += 1
        }
        return tally
    }
}
