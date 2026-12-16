import Foundation

public enum ManualClassDraft {
    public static func name(text: String) -> String? {
        let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
        if trimmed.isEmpty { return nil }
        if trimmed.count > 80 { return nil }
        return trimmed
    }
}
