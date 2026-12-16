import Foundation
public enum ModuleClosedWork {
    public static func ids(rows: [(Int, Bool, Bool, Int?, Int?)], now: Int) -> [Int] {
        var result: [Int] = []
        for (identifier, locked, done, unlock, close) in rows {
            guard locked && !done else { continue }
            if let unlock = unlock, unlock > now { continue }
            if let close = close, close <= now {
                result.append(identifier)
            }
        }
        return result
    }
}
