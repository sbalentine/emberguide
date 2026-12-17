import Foundation

public enum SparkAssessmentTiming {
    public static func label(day:Int,today:Int,includePast:Bool,formatted:String) -> String? {
        if day < today { return includePast ? "past" : nil }
        if day == today { return "today" }
        return day == today + 1 ? "tomorrow" : formatted
    }
}
