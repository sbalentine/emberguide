import Foundation
public enum StreakScoreCutoff {
    public static func firstFailure(percentages: [Double], threshold: Int) -> Int? {
        let cutoff = Double(threshold)
        for (index, value) in percentages.enumerated() {
            if value < cutoff {
                return index
            }
        }
        return nil
    }
}
