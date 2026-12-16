import Foundation

public enum CategoryExamples {
    public static func examples(rows: [(String, String)], id: String) -> [String] {
        var collected: [String] = []
        for row in rows {
            if row.0 == id {
                if collected.count == 5 { break }
                collected.append(row.1)
            }
        }
        return collected
    }
}
