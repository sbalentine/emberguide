import Foundation
public enum StrongScoreRecovery {
    public static func remaining(newest: [Double], threshold: Double, goal: Int) -> Int {
        var streak = 0
        for score in newest {
            if score >= threshold {
                streak += 1
            } else {
                break
            }
        }
        let deficit = goal - streak
        return deficit < 0 ? 0 : deficit
    }
}
