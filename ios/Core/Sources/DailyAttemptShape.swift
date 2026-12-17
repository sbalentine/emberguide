import Foundation

public enum DailyAttemptShape {
    public static func valid(dateValid: Bool, attempts: Int?, attemptTimeValid: Bool, error: String?) -> Bool {
        guard dateValid else { return false }
        guard let count = attempts, count > 0 else { return false }
        guard attemptTimeValid else { return false }
        if let message = error {
            return !message.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        }
        return true
    }
}
