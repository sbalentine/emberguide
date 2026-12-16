import Foundation
public enum JournalEventOrder {
    public static func combine(previous: Bool, missing: [String], resolved: [String], grades: [String], due: [String], submissions: [String]) -> [String] {
        guard previous else { return [] }
        return missing + resolved + grades + due + submissions
    }
}
