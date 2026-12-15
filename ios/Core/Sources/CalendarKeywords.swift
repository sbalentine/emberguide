import Foundation

public enum CalendarKeywords {
    public static func parse(_ text: String) -> [String]? {
        var result: [String] = []
        for part in text.components(separatedBy: CharacterSet(charactersIn: ",\n")) {
            let word = part.trimmingCharacters(in: .whitespacesAndNewlines)
            if word.isEmpty || result.contains(word) { continue }
            guard result.count < 25, word.unicodeScalars.count <= 80 else { return nil }
            result.append(word)
        }
        return result
    }
}
