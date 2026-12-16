import Foundation
public enum CalendarDayBuckets {
    public static func buckets(rows: [(Int, Int, Int)], from: Int, to: Int) -> [Int: [Int]] {
        var result: [Int: [Int]] = [:]
        guard from <= to else { return result }
        for (id, start, end) in rows {
            guard start <= end else { continue }
            let lo = max(start, from)
            let hi = min(end, to)
            guard lo <= hi else { continue }
            var day = lo
            while day <= hi {
                result[day, default: []].append(id)
                day += 1
            }
        }
        return result
    }
}
