import Foundation
public enum GradeCategoryRatios {
    public static func values(rows: [(Double, Double, Double)]) -> [Double?] {
        rows.map { row in
            let earned = row.0
            let possible = row.1
            let weight = row.2
            if weight > 0 && possible > 0 {
                return earned / possible
            }
            return nil
        }
    }
}
