import Foundation

public enum SparkSourceSections {
    public static func sections(text: String) -> [String] {
        let normalized = text.replacingOccurrences(of: "\r\n", with: "\n")
        var collected: [String] = []
        var current = ""
        for (index, line) in normalized.components(separatedBy: "\n").enumerated() {
            if index > 0 && line.hasPrefix("Title: ") {
                collected.append(current)
                current = line
            } else {
                current += current.isEmpty ? line : "\n" + line
            }
        }
        collected.append(current)
        return collected
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty }
    }
}
