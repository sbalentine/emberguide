import Foundation
public enum CalendarGridOffsets {
    public static func offsets(firstWeekday: Int, weekStart: Int, count: Int) -> [Int?] {
        guard count > 0 else { return [] }
        let lead = ((firstWeekday - weekStart) % 7 + 7) % 7
        var cells: [Int?] = Array(repeating: nil as Int?, count: lead)
        var day = 1
        while day <= count {
            cells.append(day)
            day += 1
        }
        let trailing = (7 - (lead + count) % 7) % 7
        if trailing > 0 {
            cells.append(contentsOf: Array(repeating: nil as Int?, count: trailing))
        }
        return cells
    }
}
