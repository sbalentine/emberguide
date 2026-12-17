import Foundation

public enum ScheduledAttemptLedger {
    public static func mark(previous: [String: [String]], kind: String, day: String, due: Bool) -> [String: [String]] {
        guard due else { return previous }
        var ledger = previous
        var dates = ledger[kind] ?? []
        if !dates.contains(day) {
            dates.append(day)
        }
        ledger[kind] = dates
        return ledger
    }
}
