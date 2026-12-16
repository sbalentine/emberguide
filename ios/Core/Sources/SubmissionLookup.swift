import Foundation

public enum SubmissionLookup {
    public static func value(data: [String: [String: String]], course: String?, assignment: String?) -> String? {
        guard let courseKey = course, let assignmentKey = assignment else { return nil }
        return data[courseKey]?[assignmentKey]
    }
}
