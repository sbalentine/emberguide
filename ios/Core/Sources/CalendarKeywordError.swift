import Foundation
public enum CalendarKeywordError {
    public static func message(keywords: [String]) -> String? {
        if keywords.count > 25 {
            return "Add no more than 25 excluded keywords"
        }
        if keywords.contains(where: { $0.unicodeScalars.count > 80 }) {
            return "Excluded keywords must be 80 characters or fewer"
        }
        return nil
    }
}
