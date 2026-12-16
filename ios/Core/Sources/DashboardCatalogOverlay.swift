import Foundation

public enum DashboardCatalogOverlay {
    public static func merge(base: [String: String], modules: [String: String], assignments: [String: String]) -> [String: String] {
        var result = base
        for (key, value) in modules { result[key] = value }
        for (key, value) in assignments { result[key] = value }
        return result
    }
}
