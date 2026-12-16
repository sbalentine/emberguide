import Foundation

public enum ModuleCompletedCounts {
    public static func totals(rows: [(Int, String?)]) -> [Int: Int] {
        var result: [Int: Int] = [:]
        for (id, status) in rows {
            let counted = (status == "done" || status == "late")
            result[id, default: 0] += counted ? 1 : 0
        }
        return result
    }
}
