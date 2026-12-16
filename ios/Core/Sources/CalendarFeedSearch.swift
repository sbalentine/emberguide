import Foundation
public enum CalendarFeedSearch {
    public static func matching(rows: [(String, String, String)], keyword: String) -> [Int] {
        let term = keyword.lowercased()
        var indices: [Int] = []
        for (index, row) in rows.enumerated() {
            let searchable = [row.0, row.1, row.2].joined(separator: " ").lowercased()
            if searchable.contains(term) {
                indices.append(index)
            }
        }
        return indices
    }
}
