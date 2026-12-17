import Foundation
public enum JournalAssignmentIndex {
    public static func index(_ rows: [(String?, String?)]) -> [String: Int] {
        var lookup: [String: Int] = [:]
        for (position, row) in rows.enumerated() {
            guard let courseID = row.0, let assignmentID = row.1 else { continue }
            lookup["\(courseID):\(assignmentID)"] = position
        }
        return lookup
    }
}
