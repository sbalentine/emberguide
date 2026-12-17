import Foundation
public enum WeightEditorValidation {
    public static func valid(rows: [(String, Double)]) -> Bool {
        var seen = Set<String>()
        var total = 0.0
        for (rawName, weight) in rows {
            let name = rawName.trimmingCharacters(in: .whitespacesAndNewlines)
            guard !name.isEmpty, name.count <= 80 else { return false }
            let key = name.lowercased()
            guard seen.insert(key).inserted else { return false }
            guard weight.isFinite, weight >= 0, weight <= 100 else { return false }
            total += weight
        }
        return total > 0 && total <= 100.000001
    }
}
