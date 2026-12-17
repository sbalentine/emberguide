import Foundation

public enum SchoolYearBounds {
    public static func valid(_ first: Date, _ last: Date) -> Bool {
        var cal = Calendar(identifier: .gregorian)
        cal.timeZone = TimeZone(identifier: "UTC") ?? TimeZone(secondsFromGMT: 0)!
        let f = cal.date(from: cal.dateComponents([.year, .month, .day], from: first)) ?? first
        let l = cal.date(from: cal.dateComponents([.year, .month, .day], from: last)) ?? last
        let days = cal.dateComponents([.day], from: f, to: l).day ?? 0
        return days >= 0 && days <= 550
    }
}
