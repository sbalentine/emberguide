import Foundation
public enum SparkNearestWeek {
    public static func day(candidates: [Int], today: Int) -> Int? {
        var best: Int?
        var bestDistance = Int.max
        for candidate in candidates {
            let distance = candidate >= today ? candidate - today : today - candidate
            if distance < bestDistance {
                bestDistance = distance
                best = candidate
            }
        }
        return best
    }
}
