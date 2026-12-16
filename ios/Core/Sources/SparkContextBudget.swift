import Foundation

public enum SparkContextBudget {
    public static func trim(text:String,limit:Int) -> String {
        let scalars = text.unicodeScalars
        let budget = max(0, limit)
        guard scalars.count > budget else { return text }
        var prefix = String(scalars.prefix(budget))
        while let last = prefix.unicodeScalars.last, last.properties.isWhitespace {
            prefix.unicodeScalars.removeLast()
        }
        return prefix + "\n…(trimmed to fit)"
    }
}
