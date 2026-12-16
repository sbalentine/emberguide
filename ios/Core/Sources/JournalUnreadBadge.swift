import Foundation
public enum JournalUnreadBadge {
    public static func counts(rows: [(Int, String)], after: Int) -> [String: Int] {
        var seenIdentifiers = Set<Int>()
        var tally: [String: Int] = [:]
        for (identifier, eventType) in rows {
            guard identifier > after else { continue }
            guard seenIdentifiers.insert(identifier).inserted else { continue }
            tally[eventType, default: 0] += 1
        }
        return tally
    }
}
