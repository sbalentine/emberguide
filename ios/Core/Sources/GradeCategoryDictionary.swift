import Foundation

public enum GradeCategoryDictionary {
    public static func valid(mode: String, rows: [(String, String, Double)], assigned: [String: String]) -> Bool {
        guard mode == "points" || mode == "weighted" else { return false }

        var seenIds = Set<String>()
        var seenNames = Set<String>()
        var total = 0.0

        for (rawId, rawName, weight) in rows {
            guard isAsciiIdentifier(rawId), seenIds.insert(rawId).inserted else { return false }
            let name = rawName.trimmingCharacters(in: .whitespacesAndNewlines)
            guard !name.isEmpty, name.count <= 80 else { return false }
            guard seenNames.insert(name.lowercased()).inserted else { return false }
            guard weight.isFinite, weight >= 0, weight <= 100 else { return false }
            total += weight
        }

        guard total <= 100.000001 else { return false }
        if mode == "weighted", total <= 0 { return false }

        let knownIds = Set(rows.map { $0.0 })
        for (assignmentKey, categoryId) in assigned {
            guard isAssignmentKey(assignmentKey), knownIds.contains(categoryId) else { return false }
        }
        return true
    }

    private static func isAsciiIdentifier(_ value: String) -> Bool {
        guard !value.isEmpty else { return false }
        return value.allSatisfy { character in
            guard let scalar = character.unicodeScalars.first, scalar.isASCII else { return false }
            let code = scalar.value
            return (code >= 48 && code <= 57) || (code >= 65 && code <= 90) || (code >= 97 && code <= 122) || character == "-"
        }
    }

    private static func isAssignmentKey(_ value: String) -> Bool {
        for prefix in ["canvas-", "custom-"] where value.hasPrefix(prefix) {
            return value.count > prefix.count
        }
        return false
    }
}
