import Foundation
public enum CustomGradeIdentity {
    public static func fields(id: String, day: String) -> [String: String] {
        return [
            "assignment_id": "custom-\(id)",
            "graded_at": "\(day)T12:00:00"
        ]
    }
}
