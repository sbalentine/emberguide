import Foundation
public enum CatalogRefresh {
    public static func merge(visible: [String], previous: [String: [String]], success: [String: [String]]) -> [String: [String]] {
        var catalog: [String: [String]] = [:]
        for course in visible {
            if let ids = success[course] {
                catalog[course] = ids
            } else if let ids = previous[course] {
                catalog[course] = ids
            }
        }
        return catalog
    }
}
