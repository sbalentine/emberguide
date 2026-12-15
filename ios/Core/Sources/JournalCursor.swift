import Foundation

public enum JournalCursor {
    public static func filter(_ ids: [Int], after: Int?) -> [Int] {
        guard let cursor = after else {
            return ids
        }
        var kept = [Int]()
        kept.reserveCapacity(ids.count)
        for identifier in ids where identifier > cursor {
            kept.append(identifier)
        }
        return kept
    }
}
