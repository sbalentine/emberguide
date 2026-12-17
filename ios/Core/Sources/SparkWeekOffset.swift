import Foundation

public enum SparkWeekOffset {
    public static func shift(monday: Int, relative: String) -> Int {
        let key = relative.lowercased()
        switch key {
        case "next": return monday + 7
        case "last": return monday - 7
        default: return monday
        }
    }
}
