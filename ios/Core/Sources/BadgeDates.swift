import Foundation

public enum BadgeDates {
    public static func valid(_ badges: [String:String]) -> Bool {
        badges.values.allSatisfy { value in
            let parts = value.split(separator: "-", omittingEmptySubsequences: false)
            guard parts.map({ $0.count }) == [4,2,2],
                  parts.allSatisfy({ $0.allSatisfy { $0.isASCII && $0.isNumber } }),
                  let year = Int(parts[0]), year > 0, let month = Int(parts[1]),
                  (1...12).contains(month), let day = Int(parts[2]) else { return false }
            let leap = year % 4 == 0 && (year % 100 != 0 || year % 400 == 0)
            let lengths = [31, leap ? 29 : 28, 31,30,31,30,31,31,30,31,30,31]
            return (1...lengths[month - 1]).contains(day)
        }
    }
}
