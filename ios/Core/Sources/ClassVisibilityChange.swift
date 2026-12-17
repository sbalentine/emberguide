import Foundation

public enum ClassVisibilityChange {
    public static func updated(hidden: [Int], course: Int, hide: Bool) -> [Int] {
        var ids = Set<Int>()
        for existing in hidden {
            ids.insert(existing)
        }
        if hide {
            ids.insert(course)
        } else {
            ids.remove(course)
        }
        return ids.sorted()
    }
}
