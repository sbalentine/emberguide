import Foundation

public enum CourseIcon {
    private struct Rule {
        let keywords: [String]
        let wordKeywords: [String]
        let symbol: String
    }

    private static let rules: [Rule] = [
        Rule(keywords: ["science", "biology", "chemistry", "physics"], wordKeywords: [], symbol: "🧪"),
        Rule(keywords: ["math", "algebra", "geometry", "calculus"], wordKeywords: [], symbol: "➗"),
        Rule(keywords: ["language arts", "english", "reading", "literature"], wordKeywords: ["ela"], symbol: "📚"),
        Rule(keywords: ["social studies", "history", "geography", "civics"], wordKeywords: ["ss"], symbol: "🌎"),
        Rule(keywords: ["drama", "theater", "theatre"], wordKeywords: [], symbol: "🎭"),
        Rule(keywords: ["art"], wordKeywords: [], symbol: "🎨"),
        Rule(keywords: ["music", "band", "choir"], wordKeywords: [], symbol: "🎵"),
        Rule(keywords: ["physical education"], wordKeywords: ["pe"], symbol: "🏃")
    ]

    public static func symbol(_ name: String) -> String {
        let text = name.lowercased()
        for rule in rules {
            if rule.keywords.contains(where: { text.contains($0) }) {
                return rule.symbol
            }
            if rule.wordKeywords.contains(where: { isWholeWord($0, in: text) }) {
                return rule.symbol
            }
        }
        return "🎓"
    }

    private static func isWholeWord(_ word: String, in text: String) -> Bool {
        let chars = Array(text)
        let target = Array(word)
        guard !target.isEmpty, chars.count >= target.count else { return false }
        var start = 0
        while start <= chars.count - target.count {
            var matched = true
            for offset in 0..<target.count where chars[start + offset] != target[offset] {
                matched = false
                break
            }
            if matched {
                let beforeIsWord = start > 0 ? isWordChar(chars[start - 1]) : false
                let afterIndex = start + target.count
                let afterIsWord = afterIndex < chars.count ? isWordChar(chars[afterIndex]) : false
                if !beforeIsWord && !afterIsWord { return true }
            }
            start += 1
        }
        return false
    }

    private static func isWordChar(_ character: Character) -> Bool {
        return character.isLetter || character.isNumber || character == "_"
    }
}
