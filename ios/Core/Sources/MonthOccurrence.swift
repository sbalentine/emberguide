import Foundation
public enum MonthOccurrence {
    public static func offset(firstWeekday: Int, byDay: String) -> Int? {
        let names = ["SU", "MO", "TU", "WE", "TH", "FR", "SA"]
        guard byDay.count == 3 else { return nil }
        guard let d = Int(String(byDay[byDay.startIndex])), (1...5).contains(d) else { return nil }
        guard let w = names.firstIndex(of: String(byDay.suffix(2))) else { return nil }
        let shift = ((w - firstWeekday) % 7 + 7) % 7
        return shift + (d - 1) * 7
    }
}
