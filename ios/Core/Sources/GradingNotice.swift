import Foundation
public enum GradingNotice {
    public static func message(_ count: Int) -> String? {
        guard count > 0 else { return nil }
        let noun = count == 1 ? "assignment" : "assignments"
        return "Provisional grade: \(count) uncategorized graded \(noun) excluded. Assign categories to update."
    }
}
