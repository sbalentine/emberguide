import Foundation
public enum CalendarOrdering {
    public static func indices(feed: [(Int, String)], manual: [(Int, String)]) -> [Int] {
        let combined = feed + manual
        return combined.enumerated()
            .sorted { lhs, rhs in
                if lhs.element.0 != rhs.element.0 {
                    return lhs.element.0 < rhs.element.0
                }
                if lhs.element.1 != rhs.element.1 {
                    return lhs.element.1 < rhs.element.1
                }
                return lhs.offset < rhs.offset
            }
            .map { $0.offset }
    }
}
