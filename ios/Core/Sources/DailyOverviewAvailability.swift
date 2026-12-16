import Foundation
public enum DailyOverviewAvailability {
    public static func state(day: String, today: String, generated: Int?, now: Int, hasOverview: Bool, hasError: Bool) -> String {
        if day == today {
            if hasOverview, let generatedAt = generated, generatedAt <= now {
                return "ready"
            }
            if hasError {
                return "error"
            }
        }
        return "waiting"
    }
}
