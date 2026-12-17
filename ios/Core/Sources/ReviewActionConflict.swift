import Foundation
public enum ReviewActionConflict {
    public static func error(required: Bool, hidden: Bool, changed: Bool) -> String? {
        if !required {
            return "That grade no longer requires review. Reload the dashboard."
        }
        if hidden {
            return "That assignment is hidden. Reload the dashboard."
        }
        if changed {
            return "The grade changed since this page loaded. Reload it and review the current score."
        }
        return nil
    }
}
