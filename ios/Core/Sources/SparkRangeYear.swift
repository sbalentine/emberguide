import Foundation
public enum SparkRangeYear {
    public static func start(explicit: Int?, end: Int?, month: Int, endMonth: Int?) -> Int? {
        if let explicit = explicit { return explicit }
        guard let end = end else { return nil }
        var year = end
        if let endMonth = endMonth, endMonth < month { year -= 1 }
        return year
    }
}
