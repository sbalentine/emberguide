import Foundation
public enum ModuleOpenableQueue {
    public static func ids(rows: [(Int, Bool, Bool, Int?, Int?)], now: Int) -> [Int] {
        var result: [Int] = []
        for row in rows {
            let identifier = row.0
            let done = row.1
            let locked = row.2
            if !done && !locked {
                result.append(identifier)
            }
        }
        return result
    }
}
