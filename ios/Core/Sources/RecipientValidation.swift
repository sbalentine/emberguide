import Foundation

public enum RecipientValidation {
    public static func error(_ emails: [String], label: String, required: Bool) -> String? {
        if required, emails.isEmpty {
            return "Enter at least one \(label) email address"
        }
        for email in emails where !isValidScheduledEmail(email) {
            return "Invalid email address: \(email)"
        }
        return nil
    }

    private static func isValidScheduledEmail(_ value: String) -> Bool {
        // Ruby checks ASCII whitespace and delimiters by code point, including CRLF.
        let scalars = value.unicodeScalars
        guard !scalars.contains(where: { $0.value == 32 || (9...13).contains($0.value) }) else { return false }
        let parts = scalars.split(separator: "@", omittingEmptySubsequences: false)
        guard parts.count == 2, !parts[0].isEmpty else { return false }
        return parts[1].dropFirst().dropLast().contains(".")
    }
}
