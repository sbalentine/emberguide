import Foundation
public enum TrendChronology {
    public static func indices(rows: [(Int?, Int?, Double?, Double?)]) -> [Int] {
        var eligible: [(Int, Int)] = []
        for (index, row) in rows.enumerated() {
            let (graded, due, score, possible) = row
            guard let recorded = graded ?? due else { continue }
            guard score != nil else { continue }
            guard let possibleValue = possible else { continue }
            if possibleValue < 0 { continue }
            eligible.append((recorded, index))
        }
        eligible.sort { lhs, rhs in
            if lhs.0 != rhs.0 { return lhs.0 < rhs.0 }
            return lhs.1 < rhs.1
        }
        return eligible.map { $0.1 }
    }
}
