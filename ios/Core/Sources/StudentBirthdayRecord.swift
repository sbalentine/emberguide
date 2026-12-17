import Foundation
public enum StudentBirthdayRecord {
    public static func valid(record: [String: Int?]) -> Bool {
        guard record.count == 2 else { return false }
        guard let month = record["birthday_month"], let day = record["birthday_day"] else { return false }
        if month == nil && day == nil { return true }
        guard let monthValue = month, let dayValue = day else { return false }
        guard monthValue >= 1, monthValue <= 12, dayValue >= 1, dayValue <= 31 else { return false }
        let lengths = [31, 29, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31]
        return dayValue <= lengths[monthValue - 1]
    }
}
