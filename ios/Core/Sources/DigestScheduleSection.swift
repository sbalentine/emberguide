import Foundation

public enum DigestScheduleSection {
    public static func lines(events: [(String, String, String, Bool)]) -> [String] {
        var result: [String] = ["", "UPCOMING SCHEDULE CHANGES"]
        if events.isEmpty {
            result.append("No important dates in the next 30 days.")
        } else {
            for (title, start, end, hasEnd) in events {
                if hasEnd {
                    result.append("\(title) - \(start) through \(end)")
                } else {
                    result.append("\(title) - \(start)")
                }
            }
        }
        return result
    }
}
