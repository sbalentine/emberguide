import Foundation

public enum EventDuration {
    public static func lastDay(_ start: Int, _ exclusiveEnd: Int?) -> Int {
        guard let end = exclusiveEnd, end > start else { return start }
        return end - 1
    }
}
