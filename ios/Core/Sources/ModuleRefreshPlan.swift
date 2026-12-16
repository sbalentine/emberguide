import Foundation
public enum ModuleRefreshPlan {
    public static func indices(rows: [(Bool, Bool?, Int?)]) -> [Int] {
        var result: [Int] = []
        for (index, row) in rows.enumerated() {
            let hasPath = row.0
            let locked = row.1
            let age = row.2
            if !hasPath { continue }
            if locked == true { continue }
            if let age = age, age < 3600 { continue }
            result.append(index)
        }
        return result
    }
}
