import Foundation
public enum CanvasEditableIndex {
    public static func indices(rows: [(String?, Bool)]) -> [Int] {
        var seen = Set<String>()
        var result = [Int]()
        for (index, row) in rows.enumerated() {
            guard let assignmentId = row.0 else { continue }
            if row.1 { continue }
            if seen.contains(assignmentId) { continue }
            seen.insert(assignmentId)
            result.append(index)
        }
        return result
    }
}
