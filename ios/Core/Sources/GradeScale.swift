import Foundation

public enum GradeScale {
    public static func letter(_ percent: Double?) -> String? {
        guard let p = percent else { return nil }
        if p >= 97 { return "A+" }
        if p >= 94 { return "A" }
        if p >= 90 { return "A-" }
        if p >= 87 { return "B+" }
        if p >= 84 { return "B" }
        if p >= 80 { return "B-" }
        if p >= 77 { return "C+" }
        if p >= 74 { return "C" }
        if p >= 70 { return "C-" }
        if p >= 67 { return "D+" }
        if p >= 64 { return "D" }
        if p >= 60 { return "D-" }
        return "F"
    }
}
