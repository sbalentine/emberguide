import Foundation

public enum CalendarLines {
    public static func unfold(_ text: String) -> [String] {
        let normalized = text.replacingOccurrences(of: "\r\n", with: "\n")
            .replacingOccurrences(of: "\r", with: "\n")
        var lines = normalized.components(separatedBy: "\n")
        while lines.last == "" { lines.removeLast() }
        var result: [String] = []
        for line in lines {
            if !result.isEmpty && (line.hasPrefix(" ") || line.hasPrefix("\t")) {
                result[result.count - 1] += line.dropFirst()
            } else {
                result.append(line)
            }
        }
        return result
    }
}
