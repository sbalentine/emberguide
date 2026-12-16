import Foundation
public enum DigestOverviewSource {
    public static func label(generated: String?, updated: String?) -> String {
        func normalized(_ value: String?) -> String {
            guard let value = value else { return "unknown" }
            let trimmed = value.trimmingCharacters(in: .whitespacesAndNewlines)
            return trimmed.isEmpty ? "unknown" : trimmed
        }
        let prepared = normalized(generated)
        let refreshed = normalized(updated)
        return "Prepared \(prepared); Canvas last refreshed \(refreshed). Check the current details below."
    }
}
