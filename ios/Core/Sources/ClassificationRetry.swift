import Foundation
public enum ClassificationRetry {
    public static func canApply(enabled: Bool, mode: String, before: [String: String], after: [String: String]) -> Bool {
        return enabled && mode == "weighted" && before == after
    }
}
