import Foundation
public enum ModuleLink {
    public static func assignment(_ type: String, _ contentID: Int?, _ assignmentID: Int?) -> Int? {
        switch type {
        case "Assignment":
            return contentID
        case "Quiz":
            return assignmentID
        default:
            return nil
        }
    }
}
