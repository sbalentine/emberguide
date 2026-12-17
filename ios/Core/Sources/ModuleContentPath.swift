import Foundation

public enum ModuleContentPath {
    public static func path(_ course: String, _ kind: String, _ content: String?, _ page: String?) -> String? {
        func escape(_ value: String) -> String {
            value.utf8.map { byte in
                switch byte {
                case 65...90, 97...122, 48...57, 45, 46, 95, 126: return String(UnicodeScalar(byte))
                case 32: return "+"
                default: return String(format: "%%%02X", Int(byte))
                }
            }.joined()
        }
        let paths = ["Page": "pages", "Assignment": "assignments", "Quiz": "quizzes", "Discussion": "discussion_topics"]
        guard let path = paths[kind], let key = kind == "Page" ? page : content else { return nil }
        return "/api/v1/courses/\(escape(course))/\(path)/\(escape(key))"
    }
}
