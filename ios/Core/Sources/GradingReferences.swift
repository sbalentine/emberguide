import Foundation

public enum GradingReferences {
    private static let identifierCharacters = CharacterSet(charactersIn: "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789-")

    public static func valid(categories: [String], assignments: [String: String]) -> Bool {
        let known = Set(categories)
        for category in categories {
            guard !category.isEmpty else { return false }
            guard category.unicodeScalars.allSatisfy({ identifierCharacters.contains($0) }) else { return false }
        }
        for (key, categoryID) in assignments {
            guard !key.contains("\r"), !key.contains("\n") else { return false }
            guard key.hasPrefix("canvas-") || key.hasPrefix("custom-") else { return false }
            guard !key.dropFirst(7).isEmpty else { return false }
            guard known.contains(categoryID) else { return false }
        }
        return true
    }
}
