import Foundation

public enum DigestRecipients {
    public static func normalized(_ input: String) -> [String] {
        var seen = Set<String>()
        var result = [String]()
        for token in input.split(whereSeparator: { $0 == "," || $0 == ";" || $0.isWhitespace }) {
            let candidate = token.lowercased()
            if !candidate.isEmpty, seen.insert(candidate).inserted {
                result.append(candidate)
            }
        }
        return result
    }
}
