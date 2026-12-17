import Foundation

public enum ReviewScoreConflict {
    public static func changed(oldScore: Double, oldPoints: Double, score: Double, points: Double) -> Bool {
        return oldScore != score || oldPoints != points
    }
}
