import Foundation

public enum BirthdayDayOptions {
    private static let referenceYear = 2000

    private static let monthLengths = [31, 29, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31]

    public static func days(month: Int) -> Int {
        guard month >= 1, month <= 12 else { return 0 }
        return monthLengths[month - 1]
    }
}
