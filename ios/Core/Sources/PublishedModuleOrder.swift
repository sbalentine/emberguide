import Foundation
public enum PublishedModuleOrder {
    public static func indices(rows: [(Bool?, Int?)]) -> [Int] {
        var kept: [Int] = []
        for (index, row) in rows.enumerated() {
            if row.0 == false {
                continue
            }
            kept.append(index)
        }
        kept.sort { a, b in
            let pa = rows[a].1 ?? 0
            let pb = rows[b].1 ?? 0
            if pa != pb { return pa < pb }
            return a < b
        }
        return kept
    }
}
