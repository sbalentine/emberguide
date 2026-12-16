import Foundation

public enum StrongScoreBestRun {
    public static func longest(scores: [Double], threshold: Double) -> Int {
        var best = 0
        var current = 0
        for score in scores {
            if score >= threshold {
                current += 1
                if current > best {
                    best = current
                }
            } else {
                current = 0
            }
        }
        return best
    }
}
