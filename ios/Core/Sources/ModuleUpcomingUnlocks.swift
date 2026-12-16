import Foundation
public enum ModuleUpcomingUnlocks {
    public static func ordered(rows: [(Int, Bool, Int?)], now: Int) -> [Int] {
        var upcoming: [(Int, Int)] = []
        for row in rows {
            let identifier = row.0
            let locked = row.1
            guard let minute = row.2 else { continue }
            guard locked else { continue }
            guard minute > now else { continue }
            upcoming.append((identifier, minute))
        }
        upcoming.sort { lhs, rhs in
            if lhs.1 != rhs.1 { return lhs.1 < rhs.1 }
            return lhs.0 < rhs.0
        }
        return upcoming.map { $0.0 }
    }
}
