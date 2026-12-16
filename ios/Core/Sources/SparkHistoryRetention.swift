import Foundation

public enum SparkHistoryRetention {
    public static func prunable(rows: [(String, Int, Bool)], before: Int) -> [String] {
        var result: [String] = []
        for row in rows {
            let identifier = row.0
            let stamp = row.1
            let busy = row.2
            if !busy && stamp < before {
                result.append(identifier)
            }
        }
        return result
    }
}
