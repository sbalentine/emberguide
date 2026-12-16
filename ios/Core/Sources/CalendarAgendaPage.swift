import Foundation

public enum CalendarAgendaPage {
    public static func ids(rows: [(Int, Int, Int)], today: Int, days: Int, offset: Int, limit: Int) -> [Int] {
        let lastDay = today + days
        let matched = rows.filter { $0.2 >= today && $0.1 <= lastDay }.map { $0.0 }
        let skip = offset > 0 ? offset : 0
        let take = limit > 0 ? limit : 0
        guard take > 0, skip < matched.count else { return [] }
        return Array(matched.dropFirst(skip).prefix(take))
    }
}
