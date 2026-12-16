import Foundation
public enum SubmissionCompletion {
    public static func indices(statuses: [String]) -> [Int] {
        let incomplete: Set<String> = ["not-submitted", "missing-status"]
        return statuses.indices.filter { !incomplete.contains(statuses[$0]) }
    }
}
