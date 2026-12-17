import Foundation
public enum BirthdaySettingEdit {
    public static func selection(month: Int?, day: Int?) -> [Int]? {
        if month == nil && day == nil { return [] }
        guard let m = month, let d = day else { return nil }
        guard (1...12).contains(m), (1...31).contains(d) else { return nil }
        guard isValidDate(year: 2000, month: m, day: d) else { return nil }
        return [m, d]
    }

    private static func isValidDate(year: Int, month: Int, day: Int) -> Bool {
        let monthLengths = [31, isLeap(year) ? 29 : 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31]
        guard month >= 1, month <= monthLengths.count else { return false }
        return day >= 1 && day <= monthLengths[month - 1]
    }

    private static func isLeap(_ year: Int) -> Bool {
        year % 4 == 0 && (year % 100 != 0 || year % 400 == 0)
    }
}
