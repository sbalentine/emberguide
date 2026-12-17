import Foundation

public enum CalendarAgendaSearch {
    public static func ids(rows: [(Int, String, String, String)], query: String) -> [Int] {
        let words = query.split(separator: " ").map { $0.lowercased() }
        guard !words.isEmpty else { return rows.map { $0.0 } }
        return rows.filter { row in
            let haystack = [row.1, row.2, row.3].joined(separator: " ").lowercased()
            return words.allSatisfy { haystack.contains($0) }
        }.map { $0.0 }
    }
}
