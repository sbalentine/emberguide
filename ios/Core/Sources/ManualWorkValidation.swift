import Foundation
public enum ManualWorkValidation {
    public static func message(_ name: String, knownClass: Bool, validDate: Bool) -> String? {
        let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
        if trimmed.isEmpty {
            return "Assignment name is required"
        }
        if trimmed.unicodeScalars.count > 255 {
            return "Assignment names must be 255 characters or fewer"
        }
        if !knownClass {
            return "Select a valid class"
        }
        if !validDate {
            return "A valid due date and time are required"
        }
        return nil
    }
}
