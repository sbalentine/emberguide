import Foundation

public enum ModuleDeepLink {
    public static func path(_ course: String, module: String, item: String?, kind: String?) -> String? {
        let courseID = escape(course)
        let moduleID = escape(module)
        guard let itemID = item else {
            return "/courses/\(courseID)/modules/\(moduleID)"
        }
        if kind == "SubHeader" { return nil }
        return "/courses/\(courseID)/modules/items/\(escape(itemID))"
    }

    private static func escape(_ value: String) -> String {
        let allowed = CharacterSet(charactersIn: "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-._~")
        return value.addingPercentEncoding(withAllowedCharacters: allowed) ?? value
    }
}
