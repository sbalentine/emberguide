import Foundation

public enum DailyRepeats {
    public static func days(start: Int, interval: Int, count: Int?, until: Int?) -> [Int] {
        let step = max(interval, 1)
        let maxOccurrences: Int
        if let count = count {
            maxOccurrences = min(count, 500)
        } else {
            maxOccurrences = 500
        }

        var results: [Int] = []
        var index = 1
        while index < maxOccurrences {
            guard let day = dayNumber(start: start, step: step, index: index) else { break }
            if let until = until, day > until { break }
            results.append(day)
            if count == nil && until == nil { break }
            index += 1
        }
        return results
    }

    private static func dayNumber(start: Int, step: Int, index: Int) -> Int? {
        let product = index.multipliedReportingOverflow(by: step)
        guard !product.overflow else { return nil }
        let sum = start.addingReportingOverflow(product.partialValue)
        guard !sum.overflow else { return nil }
        return sum.partialValue
    }
}
