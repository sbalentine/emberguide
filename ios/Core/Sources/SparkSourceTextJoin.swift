import Foundation

public enum SparkSourceTextJoin {
    public static func text(entries: [[String: String]]) -> String {
        var collected: [String] = []
        for entry in entries {
            guard entry["type"] == "text" else { continue }
            guard let value = entry["text"] else { continue }
            collected.append(value)
        }
        let joined = collected.joined(separator: "\n")
        return joined.replacingOccurrences(of: "\r\n", with: "\n")
    }
}
