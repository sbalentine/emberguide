import Foundation
public enum ScheduledRecipientErrors {
    public static func failure(backup: [(String, Bool)], digest: [(String, Bool)], backupOn: Bool, digestOn: Bool) -> String? {
        if backupOn && backup.isEmpty {
            return "Enter at least one backup recipient email address"
        }
        if let firstInvalid = backup.first(where: { !$0.1 }) {
            return "Invalid email address: \(firstInvalid.0)"
        }
        if digestOn && digest.isEmpty {
            return "Enter at least one digest recipient email address"
        }
        if let firstInvalid = digest.first(where: { !$0.1 }) {
            return "Invalid email address: \(firstInvalid.0)"
        }
        return nil
    }
}
