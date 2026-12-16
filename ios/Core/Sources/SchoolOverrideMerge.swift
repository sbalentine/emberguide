import Foundation
public enum SchoolOverrideMerge {
    public static func merge(closures: [String], school: [String]) -> [String: String]? {
        var overrides: [String: String] = [:]
        let sources: [(String, [String])] = [("no_school", closures), ("school", school)]
        for (kind, days) in sources {
            for day in days {
                if let previous = overrides[day], previous != kind {
                    return nil
                }
                overrides[day] = kind
            }
        }
        return overrides
    }
}
