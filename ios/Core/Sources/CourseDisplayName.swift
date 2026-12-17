import Foundation

public enum CourseDisplayName {
    public static func name(_ id: String?, _ names: [String: String]) -> String {
        guard let identifier = id else { return "Unknown Course" }
        return names[identifier] ?? "Course \(identifier)"
    }
}
