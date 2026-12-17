import Foundation
public enum CategoryAveragePreview {
    public static func averages(totals: [String: [Double]]) -> [String: Double] {
        var result: [String: Double] = [:]
        for (key, values) in totals {
            guard values.count == 2 else { continue }
            let earned = values[0]
            let possible = values[1]
            guard possible > 0 else { continue }
            result[key] = ((earned / possible) * 1000).rounded() / 10
        }
        return result
    }
}
