import Foundation

public enum SparkHistoryDates {
    public static func valid(created: String, updated: String) -> Bool {
        return isTimestamp(created) && isTimestamp(updated)
    }

    private static func isTimestamp(_ value: String) -> Bool {
        guard hasTimeZone(value) else { return false }
        let whole = ISO8601DateFormatter()
        whole.formatOptions = [.withInternetDateTime]
        if whole.date(from: value) != nil { return true }
        let fractional = ISO8601DateFormatter()
        fractional.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        return fractional.date(from: value) != nil
    }

    private static func hasTimeZone(_ value: String) -> Bool {
        guard let marker = value.firstIndex(where: { $0 == "T" || $0 == "t" }) else { return false }
        let tail = value[value.index(after: marker)...]
        if let last = tail.last, last == "Z" || last == "z" { return true }
        guard let offset = tail.lastIndex(where: { $0 == "+" || $0 == "-" }) else { return false }
        return value.distance(from: value.index(after: offset), to: value.endIndex) >= 4
    }
}
