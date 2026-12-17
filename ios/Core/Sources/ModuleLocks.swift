import Foundation
public enum ModuleLocks {
    public static func state(_ locked: Bool, unlock: Int?, close: Int?, now: Int, done: Bool) -> String? {
        guard locked else { return nil }
        if let unlock = unlock, unlock > now {
            return "upcoming"
        }
        if let close = close, close <= now {
            return done ? nil : "closed"
        }
        return "locked"
    }
}
