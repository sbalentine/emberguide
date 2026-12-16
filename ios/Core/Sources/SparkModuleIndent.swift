import Foundation

public enum SparkModuleIndent {
    public static func line(depth: Int, title: String, details: String) -> String {
        let level = depth < 0 ? 0 : depth
        let capped = level > 3 ? 3 : level
        let indent = String(repeating: "  ", count: capped)
        return "\(indent)- \(title) (\(details))"
    }
}
