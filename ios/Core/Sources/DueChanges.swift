import Foundation

public enum DueChanges {
    public static func indices(_ items: [(known: Bool, before: Date?, after: Date?)]) -> [Int] {
        var result: [Int] = []
        for (index, item) in items.enumerated() where item.known {
            if item.before != item.after {
                result.append(index)
            }
        }
        return result
    }
}
