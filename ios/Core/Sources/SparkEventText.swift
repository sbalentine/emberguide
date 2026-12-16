import Foundation
public enum SparkEventText {
    public static func line(course: String?, fallback: String?, name: String, due: String?, status: String) -> String {
        let resolvedCourse = course ?? fallback ?? ""
        let resolvedDue = due ?? "no date"
        return "- \(resolvedCourse): \(name) (due \(resolvedDue); \(status))"
    }
}
