import Foundation
public enum GradingFormWeights {
    public static func weights(rows: [(String, String, String)]) -> [String: Double]? {
        var totals: [String: Double] = [:]
        for (rawID, rawName, rawWeight) in rows {
            let identifier = rawID.trimmingCharacters(in: .whitespaces)
            let name = rawName.trimmingCharacters(in: .whitespaces)
            let weightText = rawWeight.trimmingCharacters(in: .whitespaces)
            if name.isEmpty && weightText.isEmpty { continue }
            guard let value = Double(weightText), value.isFinite else { return nil }
            totals[identifier] = value
        }
        return totals
    }
}
