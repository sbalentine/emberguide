import Foundation
public enum CatalogFailures {
    public static func errors(visible: [String], success: [String]) -> [String: String] {
        let succeeded = Set(success)
        var failures: [String: String] = [:]
        for identifier in visible where !succeeded.contains(identifier) {
            failures[identifier] = "Could not refresh assignments."
        }
        return failures
    }
}
