import Foundation
public enum CalendarRecurrenceInterval {
    public static func interval(raw: String?) -> Int {
        guard let text = raw else { return 1 }
        let spaces: Set<Character> = [" ", "\t", "\n", "\r", "\u{000B}", "\u{000C}"]
        var index = text.startIndex
        while index < text.endIndex, spaces.contains(text[index]) {
            index = text.index(after: index)
        }
        var isNegative = false
        if index < text.endIndex, text[index] == "+" || text[index] == "-" {
            isNegative = text[index] == "-"
            index = text.index(after: index)
        }
        var magnitude = 0
        while index < text.endIndex, let digit = text[index].wholeNumberValue, digit < 10 {
            magnitude = magnitude * 10 + digit
            index = text.index(after: index)
        }
        let value = isNegative ? -magnitude : magnitude
        return value < 1 ? 1 : value
    }
}
