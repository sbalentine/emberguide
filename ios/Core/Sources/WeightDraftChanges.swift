import Foundation

public enum WeightDraftChanges {
    public static func changed(old: [String: Double], new: [String: Double]) -> [String] {
        var identifiers = Set<String>()
        for key in old.keys { identifiers.insert(key) }
        for key in new.keys { identifiers.insert(key) }

        var result = [String]()
        result.reserveCapacity(identifiers.count)

        for identifier in identifiers {
            let previousValue = old[identifier]
            let currentValue = new[identifier]
            if previousValue == nil || currentValue == nil {
                if previousValue == nil && currentValue == nil {
                    continue
                }
                result.append(identifier)
                continue
            }
            if previousValue != currentValue {
                result.append(identifier)
            }
        }

        return result.sorted()
    }
}
