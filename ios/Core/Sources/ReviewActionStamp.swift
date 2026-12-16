import Foundation

public enum ReviewActionStamp {
    public static func stamp(reviewed: Bool, prior: String?, now: String) -> String? {
        guard reviewed else { return nil }
        return prior ?? now
    }
}
