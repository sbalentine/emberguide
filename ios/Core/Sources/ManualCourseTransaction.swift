import Foundation
public enum ManualCourseTransaction {
    public static func apply(courses: [String: String], used: [String], action: String, id: String, name: String) -> [String: String]? {
        var table = courses
        switch action {
        case "create_course":
            if table[id] != nil { return nil }
            table[id] = name
            return table
        case "update_course":
            if table[id] == nil { return nil }
            table[id] = name
            return table
        case "delete_course":
            if table[id] == nil { return nil }
            if used.contains(id) { return nil }
            table.removeValue(forKey: id)
            return table
        default:
            return nil
        }
    }
}
