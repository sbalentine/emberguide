import Foundation
public enum WeightedUnassignedNotice {
    public static func text(categories: [String?]) -> String? {
        let missing = categories.reduce(0) { partial, entry in
            entry == nil ? partial + 1 : partial
        }
        guard missing > 0 else { return nil }
        let noun = missing == 1 ? "assignment" : "assignments"
        return "Provisional grade: \(missing) uncategorized graded \(noun) excluded. Assign categories to update."
    }
}
