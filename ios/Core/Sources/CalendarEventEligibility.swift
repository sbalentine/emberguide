import Foundation
public enum CalendarEventEligibility {
    public static func indices(rows: [(Int?, String)]) -> [Int] {
        var result: [Int] = []
        var position = 0
        for row in rows {
            if row.0 != nil && !row.1.isEmpty {
                result.append(position)
            }
            position += 1
        }
        return result
    }
}
