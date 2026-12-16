import Foundation

public enum DailyRetryEligibility {
    public static let automationHour = 5
    public static let maxAttempts = 3
    public static let retrySeconds = 1200

    public static func allowed(force: Bool, hour: Int, ready: Bool, attempts: Int, elapsed: Int?) -> Bool {
        if force { return true }
        if hour < automationHour { return false }
        if ready { return false }
        if attempts >= maxAttempts { return false }
        if let elapsed = elapsed, elapsed < retrySeconds { return false }
        return true
    }
}
