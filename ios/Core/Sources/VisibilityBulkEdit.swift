import Foundation

public enum VisibilityBulkEdit {
    public static func apply(saved: [Int], selected: [Int], hidden: Bool) -> [Int] {
        var ids = Set(saved)
        let chosen = Set(selected)
        if hidden {
            ids.formUnion(chosen)
        } else {
            ids.subtract(chosen)
        }
        return Array(ids).sorted()
    }
}
