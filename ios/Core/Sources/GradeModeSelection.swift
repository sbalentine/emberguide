import Foundation
public enum GradeModeSelection {
    public static func mode(course: String, modes: [String: String]) -> String {
        return modes[course] ?? "points"
    }
}
