import Foundation

public enum CategoryAvailableWeight {
    public static func available(weights: [String: Double], editing: String) -> Double {
        var allocated = 0.0
        for (key, value) in weights where key != editing {
            allocated += value
        }
        let remaining = 100.0 - allocated
        return remaining < 0 ? 0 : remaining
    }
}
