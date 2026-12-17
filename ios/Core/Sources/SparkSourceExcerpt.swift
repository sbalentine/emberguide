import Foundation

public enum SparkSourceExcerpt {
    public static func excerpt(body: String, limit: Int) -> String? {
        guard limit > 0 else { return nil }

        var characters = Array(body)

        func dropTrailingWhitespace() {
            while let last = characters.last, last == " " || last == "\t" || last == "\n" || last == "\r" {
                characters.removeLast()
            }
        }

        dropTrailingWhitespace()

        let delimiter: [Character] = ["\n", "-", "-", "-"]
        if characters.count >= delimiter.count,
           Array(characters.suffix(delimiter.count)) == delimiter {
            characters.removeLast(delimiter.count)
            dropTrailingWhitespace()
        }

        let stripped = String(characters).trimmingCharacters(in: .whitespacesAndNewlines)
        return stripped.isEmpty ? nil : String(stripped.prefix(limit))
    }
}
