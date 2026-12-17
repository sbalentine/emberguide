import Foundation
public enum ManualSubmissionFields {
    public static func fields(id: String, completed: Bool, updated: String) -> [String: String]? {
        guard completed else { return nil }
        let assignmentID = "manual-\(id)"
        var fields: [String: String] = [:]
        fields["assignment_id"] = assignmentID
        fields["workflow_state"] = "submitted"
        fields["submitted_at"] = updated
        return fields
    }
}
