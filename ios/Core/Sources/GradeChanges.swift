import Foundation

public enum GradeChanges {
    public static func kind(previous: Double?, current: Double?, initial: Bool) -> String? {
        if initial {
            return nil
        }
        guard let current = current else {
            return nil
        }
        guard let previous = previous else {
            return "grade_posted"
        }
        return previous != current ? "grade_changed" : nil
    }
}
