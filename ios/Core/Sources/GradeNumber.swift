import Foundation

public enum GradeNumber {
    public static func text(_ value: Double?) -> String {
        guard let value = value else { return "-" }
        if value.truncatingRemainder(dividingBy: 1) == 0 {
            return String(Int(value))
        }
        let rounded = (value * 10).rounded(.toNearestOrAwayFromZero) / 10
        return String(format: "%.1f", rounded)
    }
}
