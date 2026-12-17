import Foundation

public enum JournalCursorRecovery {
    public static func gap(cursor: Int, first: Int?) -> Int {
        guard let first = first else { return 0 }
        let delta = first - cursor - 1
        return delta > 0 ? delta : 0
    }
}
