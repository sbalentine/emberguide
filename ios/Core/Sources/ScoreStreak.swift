import Foundation

public enum ScoreStreak {
    public static func count(_ rows: [(Double, Double)], threshold: Double) -> Int {
        var streak = 0
        for (score, possible) in rows {
            guard possible > 0 else { break }
            let raw = (score / possible) * 100.0
            let rounded = (raw * 10.0).rounded() / 10.0
            guard rounded >= threshold else { break }
            streak += 1
        }
        return streak
    }
}
