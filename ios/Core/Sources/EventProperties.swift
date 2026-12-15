import Foundation

public enum EventProperties {
    public static func parse(_ lines: [String]) -> [String: String] {
        let recognized: Set<String> = ["DTSTART", "DTEND", "SUMMARY", "DESCRIPTION", "LOCATION", "RRULE"]
        var properties = [String: String]()
        for line in lines {
            guard let colon = line.firstIndex(of: ":") else { continue }
            let namePart = line[line.startIndex..<colon]
            let value = String(line[line.index(after: colon)...])
            let name = namePart.split(separator: ";", maxSplits: 1, omittingEmptySubsequences: false).first.map(String.init) ?? ""
            if recognized.contains(name), properties[name] == nil {
                properties[name] = value
            }
        }
        return properties
    }
}
