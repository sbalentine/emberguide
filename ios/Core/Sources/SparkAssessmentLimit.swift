import Foundation
public enum SparkAssessmentLimit {
    public static func indices(rows: [(String, String)]) -> [Int] {
        var seen: [String: [String]] = [:]
        var accepted: [Int] = []
        for (index, row) in rows.enumerated() {
            let key = row.1.lowercased()
                .split(whereSeparator: { !$0.isASCII || !$0.isLetter && !$0.isNumber })
                .joined(separator: " ")
            guard !key.isEmpty else { continue }
            var keys = seen[row.0] ?? []
            guard !keys.contains(key), keys.count < 6 else { continue }
            keys.append(key)
            seen[row.0] = keys
            accepted.append(index)
        }
        return accepted
    }
}
