import Foundation
public enum ModuleRefreshErrors {
    public static func errors(failed: [String]) -> [String: String] {
        var result: [String: String] = [:]
        for course in failed {
            result[course] = "Could not refresh modules. Check Canvas access and try refreshing again."
        }
        return result
    }
}
