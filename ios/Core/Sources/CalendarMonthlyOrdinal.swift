import Foundation
public enum CalendarMonthlyOrdinal {
    public static func day(firstWeekday: Int, target: Int, ordinal: Int, length: Int) -> Int? {
        guard (1...5).contains(ordinal) else { return nil }
        guard (0...6).contains(target), (0...6).contains(firstWeekday) else { return nil }
        let offset = ((target - firstWeekday) % 7 + 7) % 7
        let dayValue = 1 + offset + (ordinal - 1) * 7
        return dayValue <= length ? dayValue : nil
    }
}
