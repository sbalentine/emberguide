import Foundation

public enum ManualWorkBucket {
    public static func bucket(_ due: Date?, now: Date, completed: Bool, knownClass: Bool) -> String? {
        guard knownClass, let due = due else { return nil }
        if completed {
            return "submitted"
        }
        return due < now ? "missing" : "upcoming"
    }
}
