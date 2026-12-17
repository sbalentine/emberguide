import Foundation

public enum CalendarFeedChanges {
    public static func diff(old: [String: String], fresh: [String: String]) -> [[String]] {
        var added = [String]()
        var updated = [String]()
        var removed = [String]()

        for (key, value) in fresh {
            if let prior = old[key] {
                if prior != value { updated.append(key) }
            } else {
                added.append(key)
            }
        }
        for key in old.keys where fresh[key] == nil {
            removed.append(key)
        }

        return [added.sorted(), updated.sorted(), removed.sorted()]
    }
}
