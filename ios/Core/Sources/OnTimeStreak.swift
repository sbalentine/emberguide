import Foundation
public enum OnTimeStreak {
    public static func length(_ rows: [(due: Int?, excused: Bool, submitted: Bool, late: Bool, missing: Bool)]) -> Int {
        let valid = rows.filter { $0.due != nil && !$0.excused && $0.submitted }
        let ordered = valid.sorted { ($0.due ?? 0) > ($1.due ?? 0) }
        var streak = 0
        for row in ordered {
            if row.late || row.missing { break }
            streak += 1
        }
        return streak
    }
}
