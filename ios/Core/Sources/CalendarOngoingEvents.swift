import Foundation
public enum CalendarOngoingEvents {
    public static func ids(rows: [(Int, Int, Int)], today: Int) -> [Int] {
        rows.filter { $0.1 < today && $0.2 >= today }.map { $0.0 }
    }
}
