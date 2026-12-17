import Foundation

public enum FeedJournalWindow {
    public static func rows(existing: [[String: String]], added: [[String: String]], next: Int, limit: Int) -> [[String: String]] {
        guard !added.isEmpty else { return existing }
        var journal = existing
        var cursor = next
        for var entry in added {
            entry["id"] = String(cursor)
            cursor += 1
            journal.append(entry)
        }
        guard limit > 0 else { return [] }
        return Array(journal.suffix(limit))
    }
}
