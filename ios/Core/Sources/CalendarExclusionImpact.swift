import Foundation
public enum CalendarExclusionImpact {
    public static func matches(rows: [(String, String, String)], keywords: [String]) -> [Int] {
        let normalizedKeywords = keywords.map { $0.lowercased() }
        guard !normalizedKeywords.isEmpty else { return [] }
        var hits: [Int] = []
        for (index, row) in rows.enumerated() {
            let searchable = [row.0, row.1, row.2].joined(separator: " ").lowercased()
            if normalizedKeywords.contains(where: { searchable.contains($0) }) {
                hits.append(index)
            }
        }
        return hits
    }
}
