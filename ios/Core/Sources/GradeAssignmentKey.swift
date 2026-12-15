import Foundation

public enum GradeAssignmentKey {
    public static func key(_ id: String, custom: Bool) -> String {
        custom ? id : "canvas-\(id)"
    }
}
