import Foundation

public enum ModuleInstructionSource {
    public static func resolve(kind: String, contentID: String?, assignmentID: String?) -> String? {
        switch kind {
        case "Assignment":
            return contentID
        case "Quiz":
            return assignmentID
        default:
            return nil
        }
    }
}
