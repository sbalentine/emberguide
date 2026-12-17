import Foundation
public enum SparkGradeLine {
    public static func line(course: String, value: Double?, letter: String, count: Int, notice: String?) -> String? {
        guard let value = value else { return nil }
        let percent = Int(value.rounded(.toNearestOrAwayFromZero))
        var output = "- \(course): \(percent)% (\(letter)), \(count) graded"
        if let notice = notice {
            output += ". \(notice)"
        }
        return output
    }
}
