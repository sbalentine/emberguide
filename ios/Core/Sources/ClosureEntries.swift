import Foundation

public enum ClosureEntries {
    public static func parse(_ text: String) -> [String:String]? {
        var entries: [String:String] = [:]
        for line in text.split(whereSeparator: { $0.isNewline }) {
            if let bar = line.firstIndex(of: "|") {
                let key = line[..<bar].trimmingCharacters(in: .whitespaces)
                let label = line[line.index(after: bar)...].trimmingCharacters(in: .whitespaces)
                guard key.range(of: "^[0-9]{4}-[0-9]{2}-[0-9]{2}$", options: .regularExpression) != nil,
                      entries[key] == nil || entries[key] == label else { return nil }
                entries[key] = label
            } else {
                for token in line.split(whereSeparator: { $0.isWhitespace || $0 == "," }) {
                    let key = String(token)
                    guard entries[key, default: ""].isEmpty else { return nil }
                    entries[key] = ""
                }
            }
        }
        return entries
    }
}
