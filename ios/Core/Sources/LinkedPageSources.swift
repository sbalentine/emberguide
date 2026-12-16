import Foundation
public enum LinkedPageSources {
    public static func indices(rows: [(String, Bool?, Bool)]) -> [Int] {
        var result: [Int] = []
        for (index, row) in rows.enumerated() {
            if row.0 == "Page", row.1 != true, row.2 {
                result.append(index)
            }
        }
        return result
    }
}
