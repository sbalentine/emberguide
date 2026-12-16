import Foundation

public enum InstructionLoadPlan {
    public static func route(found: Bool, loadable: Bool, cached: Bool) -> String? {
        guard found, loadable else { return nil }
        return cached ? "cached" : "fetch"
    }
}
