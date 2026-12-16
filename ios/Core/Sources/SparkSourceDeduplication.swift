import Foundation
public enum SparkSourceDeduplication {
    public static func unique(rows: [[String: String]], limit: Int) -> [[String: String]] {
        guard limit > 0 else { return [] }
        var seen: Set<String?> = []
        var kept: [[String: String]] = []
        for row in rows {
            let url = row["url"]
            if seen.contains(url) { continue }
            seen.insert(url)
            kept.append(row)
            if kept.count == limit { break }
        }
        return kept
    }
}
