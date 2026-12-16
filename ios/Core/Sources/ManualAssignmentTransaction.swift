import Foundation
public enum ManualAssignmentTransaction {
    public static func apply(items: [String: [String: String]], action: String, id: String, fields: [String: String]) -> [String: [String: String]]? {
        var result = items
        switch action {
        case "create_assignment":
            result[id] = fields
            return result
        case "update_assignment":
            guard result[id] != nil else { return nil }
            result[id] = fields
            return result
        case "delete_assignment":
            guard result[id] != nil else { return nil }
            result.removeValue(forKey: id)
            return result
        default:
            return nil
        }
    }
}
