import Foundation
public enum ChartAssignmentPercents {
    public static func values(rows: [(Double, Double)]) -> [Double?] {
        return rows.map { row in
            let (score, pointsPossible) = row
            guard pointsPossible > 0 else { return nil }
            let percentage = score / pointsPossible * 100
            return (percentage * 10).rounded() / 10
        }
    }
}
