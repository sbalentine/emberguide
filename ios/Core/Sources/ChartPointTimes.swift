import Foundation

public enum ChartPointTimes {
    public static func millis(rows: [(Int, Double?)]) -> [Int] {
        rows.compactMap { row in
            guard row.1 != nil else { return nil }
            return row.0 * 1000
        }
    }
}
