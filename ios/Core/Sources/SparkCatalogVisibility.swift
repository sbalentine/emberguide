import Foundation
public enum SparkCatalogVisibility {
    public static func indices(rows: [(String, Bool, Bool)], visible: [String]) -> [Int] {
        var result: [Int] = []
        for (index, row) in rows.enumerated() {
            if visible.contains(row.0) && row.1 && !row.2 {
                result.append(index)
            }
        }
        return result
    }
}
