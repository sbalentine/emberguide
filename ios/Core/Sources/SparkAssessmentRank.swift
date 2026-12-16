import Foundation

public enum SparkAssessmentRank {
    public static func rank(delta: Int?, day: String) -> Int {
        if let delta = delta {
            return (0...1).contains(delta) ? delta : 2
        } else if day.contains("= today") {
            return 0
        } else if day.contains("= tomorrow") {
            return 1
        } else {
            return 2
        }
    }
}
