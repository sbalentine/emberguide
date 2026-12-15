import Foundation
public enum ModuleStatus {
    public static func label(_ state: String?, _ submitted: Bool, _ late: Bool, _ missing: Bool, _ excused: Bool) -> String? {
        if excused {
            return "Excused"
        }
        if missing && !submitted {
            return "Missing"
        }
        if state == "graded" {
            return "Graded"
        }
        if submitted || state == "submitted" || state == "pending_review" {
            return late ? "Turned in late" : "Turned in"
        }
        return nil
    }
}
