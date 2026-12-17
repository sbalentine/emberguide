import Foundation

public enum PlannerDue {
    public static func date(_ todo: String?, _ assignment: String?, _ due: String?, _ start: String?) -> Date? {
        guard let raw = todo ?? assignment ?? due ?? start else { return nil }
        let parser = ISO8601DateFormatter()
        if let date = parser.date(from: raw) { return date }
        parser.formatOptions.insert(.withFractionalSeconds)
        return parser.date(from: raw)
    }
}
