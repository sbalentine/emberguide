import Foundation

public enum ScheduleChanges {
    public static func indices(_ events: [(Int,Int,String,String)], today: Int, days: Int) -> [Int] {
        let pattern = "\\b(holiday|no school|school closed|district closed|recess|break|minimum day|early (?:release|dismissal)|late start|non-student|nonstudent|staff development|teacher workday|modified (?:day|schedule))\\b"
        guard let regex = try? NSRegularExpression(pattern: pattern, options: [.caseInsensitive]) else { return [] }
        let (sum, overflow) = today.addingReportingOverflow(days)
        let limit = overflow ? (days > 0 ? Int.max : Int.min) : sum
        var result: [Int] = []
        for (index, event) in events.enumerated() {
            let (start, end, title, description) = event
            guard end >= today, start <= limit else { continue }
            if regex.firstMatch(in: title, range: NSRange(title.startIndex..., in: title)) != nil
                || regex.firstMatch(in: description, range: NSRange(description.startIndex..., in: description)) != nil {
                result.append(index)
            }
        }
        return result
    }
}
