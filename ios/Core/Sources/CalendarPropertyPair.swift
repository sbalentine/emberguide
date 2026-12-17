import Foundation
public enum CalendarPropertyPair {
    private static let allowedNames: Set<String> = [
        "DTSTART", "DTEND", "SUMMARY", "DESCRIPTION", "LOCATION", "RRULE"
    ]

    public static func pair(line: String) -> [String]? {
        guard let colonIndex = line.firstIndex(of: ":") else { return nil }
        let head = String(line[line.startIndex..<colonIndex])
        let value = String(line[line.index(after: colonIndex)...])
        var name = head
        if let semicolonIndex = head.firstIndex(of: ";") {
            name = String(head[head.startIndex..<semicolonIndex])
        }
        guard allowedNames.contains(name) else { return nil }
        return [name, value]
    }
}
