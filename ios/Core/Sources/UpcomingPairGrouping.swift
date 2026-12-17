import Foundation
public enum UpcomingPairGrouping {
    public static func groups(rows: [(Int?, Int?)]) -> [Int: [Int]] {
        var grouped: [Int: [Int]] = [:]
        for row in rows {
            guard let courseID = row.0, let assignmentID = row.1 else { continue }
            grouped[courseID, default: []].append(assignmentID)
        }
        return grouped
    }
}
