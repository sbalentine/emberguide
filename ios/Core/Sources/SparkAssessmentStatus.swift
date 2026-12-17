import Foundation

public enum SparkAssessmentStatus {
    private static let excludedPrefixes = ["Graded", "Submitted"]

    public static func indices(status: [String]) -> [Int] {
        var result: [Int] = []
        for (index, label) in status.enumerated() {
            var keep = true
            for prefix in excludedPrefixes where label.hasPrefix(prefix) {
                keep = false
            }
            if keep {
                result.append(index)
            }
        }
        return result
    }
}
