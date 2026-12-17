import Foundation
public enum ExpiryDays {
    public static func remaining(_ expiry: String?, today: String) -> Int? {
        guard let expiry = expiry else { return nil }
        guard let target = daysFromCivil(expiry), let base = daysFromCivil(today) else { return nil }
        return target - base
    }

    private static func daysFromCivil(_ text: String) -> Int? {
        let fields = text.split(separator: "-", omittingEmptySubsequences: false).map(String.init)
        guard fields.count == 3 else { return nil }
        guard fields[0].count == 4, fields[1].count == 2, fields[2].count == 2 else { return nil }
        guard allDigits(fields[0]), allDigits(fields[1]), allDigits(fields[2]) else { return nil }
        guard let year = Int(fields[0]), let month = Int(fields[1]), let day = Int(fields[2]) else { return nil }
        guard (1...12).contains(month) else { return nil }
        guard day >= 1, day <= daysIn(month: month, year: year) else { return nil }
        let y = month < 3 ? year - 1 : year
        let era = (y >= 0 ? y : y - 399) / 400
        let yoe = y - era * 400
        let mp = (month + 9) % 12
        let doy = (153 * mp + 2) / 5 + day - 1
        let doe = yoe * 365 + yoe / 4 - yoe / 100 + doy
        return era * 146097 + doe - 719468
    }

    private static func allDigits(_ s: String) -> Bool {
        guard !s.isEmpty else { return false }
        for c in s where c < "0" || c > "9" { return false }
        return true
    }

    private static func daysIn(month: Int, year: Int) -> Int {
        let common = [31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31]
        if month == 2 && isLeap(year) { return 29 }
        return common[month - 1]
    }

    private static func isLeap(_ year: Int) -> Bool {
        return (year % 4 == 0 && year % 100 != 0) || year % 400 == 0
    }
}
