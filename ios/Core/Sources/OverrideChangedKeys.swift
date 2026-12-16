import Foundation

public enum OverrideChangedKeys {
    public static func changed(before: [Int: [Double]], after: [Int: [Double]]) -> [Int] {
        var identifiers: [Int] = []
        for (assignmentID, previousValues) in before {
            guard let currentValues = after[assignmentID] else { continue }
            if previousValues.sorted() != currentValues.sorted() {
                identifiers.append(assignmentID)
            }
        }
        return identifiers.sorted()
    }
}
