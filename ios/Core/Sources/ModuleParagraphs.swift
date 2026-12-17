import Foundation
public enum ModuleParagraphs {
    public static func normalize(text: String) -> String {
        let lines = text.components(separatedBy: "\n").map { line in
            var result = ""
            var pendingSpace = false
            for ch in line {
                if ch == " " || ch == "\t" {
                    pendingSpace = true
                } else {
                    if pendingSpace && !result.isEmpty {
                        result.append(" ")
                    }
                    pendingSpace = false
                    result.append(ch)
                }
            }
            return result
        }
        var result = ""
        var run = 0
        for ch in lines.joined(separator: "\n") {
            if ch == "\n" {
                run += 1
                if run <= 2 {
                    result.append(ch)
                }
            } else {
                run = 0
                result.append(ch)
            }
        }
        return result.trimmingCharacters(in: .whitespacesAndNewlines)
    }
}
