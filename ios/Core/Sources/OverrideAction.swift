import Foundation
public enum OverrideAction {
    public static func action(found: Bool, complete: Bool, before: [String?], now: [String?]) -> String {
        guard found else { return "keep" }
        guard complete else { return "baseline" }
        return before == now ? "keep" : "remove"
    }
}
