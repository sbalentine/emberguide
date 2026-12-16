import Foundation
public enum ReviewTracking {
    public static func indices(rows: [(Bool, Bool)]) -> [Int] {
        var kept: [Int] = []
        for (position, row) in rows.enumerated() {
            if row.0 || row.1 {
                kept.append(position)
            }
        }
        return kept
    }
}
