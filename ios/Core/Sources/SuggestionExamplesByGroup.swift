import Foundation

public enum SuggestionExamplesByGroup {
    public static func examples(rows: [(String, String)], ids: [String]) -> [String: [String]] {
        var grouped: [String: [String]] = [:]
        for identifier in ids {
            var collected: [String] = []
            for row in rows {
                if row.0 == identifier {
                    collected.append(row.1)
                    if collected.count == 5 { break }
                }
            }
            grouped[identifier] = collected
        }
        return grouped
    }
}
