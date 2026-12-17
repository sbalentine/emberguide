import Foundation
public enum DigestGrades {
    public static func indices(_ times: [Int?], now: Int) -> [Int] {
        let cutoff = max(now, Int.min + 604800) - 604800
        var entries: [(index: Int, time: Int)] = []
        for (index, time) in times.enumerated() {
            guard let t = time else { continue }
            if t >= cutoff && t <= now {
                entries.append((index, t))
            }
        }
        entries.sort { a, b in
            if a.time != b.time { return a.time > b.time }
            return a.index > b.index
        }
        return entries.map { $0.index }
    }
}
