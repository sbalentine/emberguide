import Foundation

public enum DailyAttemptCounter {
    public static func next(previousDay: String?, today: String, attempts: Int) -> Int {
        guard let previousDay = previousDay, previousDay == today else {
            return 1
        }
        return attempts + 1
    }
}
