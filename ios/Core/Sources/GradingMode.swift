import Foundation
public enum GradingMode {
    public static func resolve(_ modes: [String: String], course: String) -> String? {
        let valid = ["points", "weighted"]
        if let mode = modes[course] {
            return valid.contains(mode) ? mode : nil
        }
        return "points"
    }
}
