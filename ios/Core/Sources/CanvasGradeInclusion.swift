import Foundation
public enum CanvasGradeInclusion {
    public static func indices(rows: [(Bool, Bool, Double?, Double?, Bool?)]) -> [Int] {
        var included: [Int] = []
        for (index, row) in rows.enumerated() {
            let (assignment, hidden, score, possible, omitted) = row
            if assignment && !hidden && score != nil && possible != nil && omitted != true {
                included.append(index)
            }
        }
        return included
    }
}
