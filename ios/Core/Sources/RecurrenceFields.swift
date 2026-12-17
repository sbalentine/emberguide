import Foundation
public enum RecurrenceFields {
    public static func parse(rule: String) -> [String: String] {
        var fields: [String: String] = [:]
        for part in rule.components(separatedBy: ";") {
            guard let equalsIndex = part.firstIndex(of: "=") else { continue }
            let key = String(part[part.startIndex..<equalsIndex])
            let value = String(part[part.index(after: equalsIndex)...])
            fields[key] = value
        }
        return fields
    }
}
