import Foundation

public enum WeightRules {
    public static func valid(_ entries: [(name: String, weight: Double)], weighted: Bool) -> Bool {
        var seen = Set<String>()
        var total = 0.0
        for entry in entries {
            let name = entry.name.trimmingCharacters(in: .whitespacesAndNewlines)
            guard name.count >= 1, name.unicodeScalars.count <= 80 else { return false }
            let key = name.lowercased()
            guard seen.insert(key).inserted else { return false }
            guard entry.weight.isFinite, entry.weight >= 0, entry.weight <= 100 else { return false }
            total += entry.weight
        }
        guard total <= 100.000001 else { return false }
        return weighted ? total > 0 : true
    }
}
