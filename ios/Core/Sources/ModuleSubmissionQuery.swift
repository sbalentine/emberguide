import Foundation
public enum ModuleSubmissionQuery {
    public static func query(ids: [String]) -> String {
        let params = ids.map { "assignment_ids%5B%5D=\($0)" }.joined(separator: "&")
        return "student_ids%5B%5D=self&\(params)&per_page=100"
    }
}
