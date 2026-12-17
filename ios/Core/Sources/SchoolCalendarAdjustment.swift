import Foundation

public enum SchoolCalendarAdjustment {
    public static func delta(before: [Int], after: [Int], today: Int) -> [Int] {
        func tally(_ days: [Int]) -> (completed: Int, remaining: Int) {
            let unique = Set(days)
            let completed = unique.filter { $0 < today }.count
            let remaining = unique.filter { $0 >= today }.count
            return (completed, remaining)
        }
        let prior = tally(before)
        let updated = tally(after)
        return [updated.completed - prior.completed, updated.remaining - prior.remaining]
    }
}
