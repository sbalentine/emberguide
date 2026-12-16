import Foundation

public enum ModuleStatusStyle {
    public static func style(label: String?) -> String? {
        guard let label = label else { return nil }
        switch label {
        case "Excused":
            return "done"
        case "Missing":
            return "missing"
        case "Graded":
            return "done"
        case "Turned in late":
            return "late"
        case "Turned in":
            return "done"
        default:
            return nil
        }
    }
}
