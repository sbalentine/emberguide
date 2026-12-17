import Foundation
public enum DailyDeadlineSelection {
    public static func indices(rows: [(String, String?, String, Int?, Bool)]) -> [Int] {
        var seen = Set<String>()
        var picked: [(Int, Int, String)] = []
        for (offset, row) in rows.enumerated() {
            let course = row.0
            let identifier = row.1
            let title = row.2
            let minutes = row.3
            let complete = row.4
            guard let dayMinutes = minutes else { continue }
            if complete { continue }
            let key = "\(course):\(identifier ?? title)"
            if seen.contains(key) { continue }
            seen.insert(key)
            picked.append((offset, dayMinutes, title))
        }
        return picked
            .sorted { lhs, rhs in
                if lhs.1 != rhs.1 { return lhs.1 < rhs.1 }
                return lhs.2 < rhs.2
            }
            .map { $0.0 }
    }
}
