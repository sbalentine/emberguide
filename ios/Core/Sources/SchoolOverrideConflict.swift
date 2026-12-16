import Foundation
public enum SchoolOverrideConflict {
    public static func message(closures: [String], school: [String]) -> String? {
        var overrides: [String: String] = [:]
        for day in closures {
            overrides[day] = "no_school"
        }
        for day in school {
            if let existing = overrides[day], existing != "school" {
                return "\(day) cannot be both a school day and a no-school day."
            }
            overrides[day] = "school"
        }
        return nil
    }
}
