import Foundation

public enum StudentBirthdayDraft {
    private static let daysIn2000 = [31, 29, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31]

    public static func parse(month: String, day: String) -> [Int]? {
        let trimmedMonth = month.trimmingCharacters(in: .whitespacesAndNewlines)
        let trimmedDay = day.trimmingCharacters(in: .whitespacesAndNewlines)
        if trimmedMonth.isEmpty && trimmedDay.isEmpty { return [] }
        guard let monthValue = StudentBirthdayDraft.baseTen(trimmedMonth),
              let dayValue = StudentBirthdayDraft.baseTen(trimmedDay),
              monthValue >= 1, monthValue <= 12,
              dayValue >= 1, dayValue <= StudentBirthdayDraft.daysIn2000[monthValue - 1]
        else { return nil }
        return [monthValue, dayValue]
    }

    private static func baseTen(_ text: String) -> Int? {
        var body = Substring(text)
        var negative = false
        if let first = text.first, first == "-" || first == "+" {
            negative = (first == "-")
            body = text.dropFirst()
        }
        guard !body.isEmpty, body.allSatisfy({ $0.isNumber }) else { return nil }
        var value = 0
        for character in body {
            value = value * 10 + (Int(String(character)) ?? 0)
        }
        return negative ? -value : value
    }
}
