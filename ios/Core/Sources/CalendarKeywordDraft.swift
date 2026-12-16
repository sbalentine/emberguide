import Foundation
public enum CalendarKeywordDraft {
    public static func normalized(rows: [String]) -> [String]? {
        var keywords: [String] = []
        for row in rows {
            for piece in row.split(whereSeparator: { $0 == "\n" || $0 == "," }) {
                let trimmed = piece.trimmingCharacters(in: .whitespacesAndNewlines)
                if trimmed.isEmpty { continue }
                if !keywords.contains(trimmed) { keywords.append(trimmed) }
            }
        }
        if keywords.count > 25 { return nil }
        if keywords.contains(where: { $0.count > 80 }) { return nil }
        return keywords
    }
}
