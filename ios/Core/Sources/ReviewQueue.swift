import Foundation
public enum ReviewQueue {
    public static func indices(_ items: [(low: Bool, reviewed: Bool, hidden: Bool, time: Int?, course: String, title: String)]) -> [Int] {
        var result: [Int] = []
        for (i, item) in items.enumerated() where item.low && !item.reviewed && !item.hidden {
            result.append(i)
        }
        result.sort { a, b in
            let ta = items[a].time ?? 0
            let tb = items[b].time ?? 0
            if ta != tb { return ta > tb }
            let ca = items[a].course, cb = items[b].course
            if ca != cb { return ca < cb }
            return items[a].title < items[b].title
        }
        return result
    }
}
