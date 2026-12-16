import Foundation
public enum SparkModuleDetails {
    public static func details(kind: String, due: String?, label: String?, score: String?) -> String? {
        if kind == "SubHeader" { return nil }
        var parts = [kind]
        if let due = due { parts.append("due \(due)") }
        if let label = label {
            let labelParts = [label, score].compactMap { $0 }
            parts.append(labelParts.joined(separator: " "))
        }
        return parts.joined(separator: "; ")
    }
}
