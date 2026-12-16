import Foundation
public enum ModuleItemRoute {
    public static func path(course: String, item: String, kind: String) -> String? {
        guard kind != "SubHeader" else { return nil }
        return "/courses/\(course)/modules/items/\(item)"
    }
}
