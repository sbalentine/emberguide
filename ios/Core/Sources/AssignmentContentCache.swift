import Foundation
public enum AssignmentContentCache {
    public static func reuse(hasContent: Bool, previous: String?, current: String?) -> Bool {
        return hasContent && previous == current
    }
}
