import Foundation
public enum RecipientListFailure {
    public static func error(rows: [(String, Bool)], label: String, required: Bool) -> String? {
        if required && rows.isEmpty {
            return "Enter at least one \(label) email address"
        }
        let invalid = rows.filter { !$0.1 }
        guard let firstInvalid = invalid.first else { return nil }
        return "Invalid email address: \(firstInvalid.0)"
    }
}
