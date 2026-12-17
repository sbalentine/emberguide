import Foundation

public enum CalendarWindow {
    public static func indices(_ events: [(Int, Int)], today: Int, days: Int, limit: Int?) -> [Int] {
        let lastDay = today + days
        var result: [Int] = []
        for (index, event) in events.enumerated() {
            let start = event.0
            let end = event.1
            if end >= today && start <= lastDay {
                result.append(index)
            }
        }
        if let limit = limit {
            return Array(result.prefix(max(0, limit)))
        }
        return result
    }
}
