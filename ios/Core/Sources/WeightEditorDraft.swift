import Foundation
public enum WeightEditorDraft {
    public static func parse(rows: [(String, String, String)]) -> [String: Double]? {
        var collected: [String: Double] = [:]
        for (rawID, rawName, rawWeight) in rows {
            let identifier = rawID.trimmingCharacters(in: .whitespacesAndNewlines)
            let name = rawName.trimmingCharacters(in: .whitespacesAndNewlines)
            let weightText = rawWeight.trimmingCharacters(in: .whitespacesAndNewlines)
            if name.isEmpty && weightText.isEmpty { continue }
            guard !identifier.isEmpty, !name.isEmpty else { return nil }
            guard let weight = Double(weightText), weight.isFinite, weight >= 0, weight <= 100 else { return nil }
            collected[identifier] = weight
        }
        return collected
    }
}
