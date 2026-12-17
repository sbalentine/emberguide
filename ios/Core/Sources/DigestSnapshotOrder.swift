import Foundation

public enum DigestSnapshotOrder {
    public static func indices(rows: [(Double?, Bool, String)]) -> [Int] {
        let included = rows.indices.filter { rows[$0].0 != nil || rows[$0].1 }
        return included.sorted { lhs, rhs in
            let a = rows[lhs], b = rows[rhs]
            let left = a.0?.rounded() ?? -.infinity
            let right = b.0?.rounded() ?? -.infinity
            if left != right { return left > right }
            if a.2 != b.2 { return a.2 < b.2 }
            return lhs < rhs
        }
    }
}
