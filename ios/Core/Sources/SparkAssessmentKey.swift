import Foundation

public enum SparkAssessmentKey {
    public static func key(text: String) -> String {
        var tokens: [String] = []
        var current = ""
        for scalar in text.lowercased().unicodeScalars {
            let value = scalar.value
            let isAllowed = (value >= 0x30 && value <= 0x39) || (value >= 0x61 && value <= 0x7A)
            if isAllowed {
                current.unicodeScalars.append(scalar)
            } else if !current.isEmpty {
                tokens.append(current)
                current = ""
            }
        }
        if !current.isEmpty {
            tokens.append(current)
        }
        return tokens.joined(separator: " ")
    }
}
