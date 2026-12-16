import Foundation

public enum CategoryParticipation {
    public static func inactive(weights: [String: Double], possible: [String: Double]) -> [String] {
        var result: [String] = []
        for (id, weight) in weights {
            guard weight > 0 else { continue }
            let points = possible[id] ?? 0
            if points <= 0 {
                result.append(id)
            }
        }
        return result.sorted()
    }
}
