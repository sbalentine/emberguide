import Foundation

public enum ManualClassName {
    public static func validated(_ name: String) -> String? {
        let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return nil }
        guard trimmed.unicodeScalars.count <= 80 else { return nil }
        return trimmed
    }
}
