import Foundation
public enum RecurrenceBound {
    public static func additional(frequency: String, count: Int?, hasUntil: Bool) -> Int {
        guard frequency == "DAILY" || frequency == "MONTHLY" else { return 0 }
        guard let count = count else { return hasUntil ? 499 : 1 }
        let clamped = min(max(count, 0), 500)
        return max(0, clamped - 1)
    }
}
