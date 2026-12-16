import Foundation

public enum VisibilityRestorableRows {
    public static func ids(active: [Int], saved: [Int], names: [Int: String]) -> [Int] {
        let kept = Set(saved)
        let selected = active.filter { kept.contains($0) }
        return selected.sorted { lhs, rhs in
            let leftName = (names[lhs] ?? "").lowercased()
            let rightName = (names[rhs] ?? "").lowercased()
            if leftName != rightName { return leftName < rightName }
            return lhs < rhs
        }
    }
}
