import Foundation
public enum ClosureReasonMap {
    public static func reasons(days: [Int], closures: [(Int, Int, String)]) -> [Int: [String]] {
        var result: [Int: [String]] = [:]
        for day in days {
            var titles: [String] = []
            for (start, end, title) in closures where start <= day && day <= end {
                if !titles.contains(title) {
                    titles.append(title)
                }
            }
            if !titles.isEmpty {
                result[day] = titles
            }
        }
        return result
    }
}
