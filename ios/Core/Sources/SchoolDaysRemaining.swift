import Foundation

public enum SchoolDaysRemaining {
    public static func remaining(days: [Int], today: Int) -> [Int] {
        days.filter { $0 >= today }.sorted()
    }
}
