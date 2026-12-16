import Foundation

public enum ModuleSelection {
    public static func keys(course: String, modules: [String]) -> [String] {
        var result: [String] = []
        result.reserveCapacity(modules.count)
        for module in modules {
            result.append("\(course)-\(module)")
        }
        return result
    }
}
