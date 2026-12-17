import Foundation

public enum OverrideRefreshDecision {
    public static func action(hasSubmission: Bool, complete: Bool, changed: Bool) -> String {
        guard hasSubmission else { return "keep" }
        guard complete else { return "capture" }
        return changed ? "remove" : "keep"
    }
}
