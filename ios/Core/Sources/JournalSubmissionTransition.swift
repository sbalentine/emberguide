import Foundation
public enum JournalSubmissionTransition {
    public static func posted(previous: Bool?, current: Bool) -> Bool {
        guard let previous = previous else { return false }
        return !previous && current
    }
}
