import Foundation
public enum DigestCourseAlias {
    public static func name(id: String, aliases: [String: String], fallback: String) -> String {
        if let mapped = aliases[id] {
            return mapped
        }
        return fallback
    }
}
