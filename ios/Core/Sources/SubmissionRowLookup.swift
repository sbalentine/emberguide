import Foundation
public enum SubmissionRowLookup {
    public static func indices(rows: [(Int?, Int?)]) -> [String: Int] {
        var result: [String: Int] = [:]
        for (index, row) in rows.enumerated() {
            if let aid = row.0 ?? row.1 {
                result[String(aid)] = index
            }
        }
        return result
    }
}
