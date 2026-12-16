import Foundation
public enum ModuleMissingList {
    public static func ids(rows: [(Int, String?)]) -> [Int] {
        var ordered: [Int] = []
        var seen: [Int: Bool] = [:]
        for (identifier, status) in rows {
            guard status == "missing" else { continue }
            if seen[identifier] == nil {
                seen[identifier] = true
                ordered.append(identifier)
            }
        }
        return ordered
    }
}
