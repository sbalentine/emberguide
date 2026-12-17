import Foundation

public enum Birthday {
    public static func valid(_ month: Int?, _ day: Int?) -> Bool {
        if month == nil && day == nil {
            return true
        }
        guard let m = month, let d = day else {
            return false
        }
        guard (1...12).contains(m), (1...31).contains(d) else {
            return false
        }
        let daysInMonth = [31, 29, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31]
        return d <= daysInMonth[m - 1]
    }
}
