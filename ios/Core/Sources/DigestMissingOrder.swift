import Foundation
public enum DigestMissingOrder {
    public static func indices(rows: [(Int?, String, Bool)]) -> [Int] {
        var kept: [(epoch: Int, index: Int, title: String)] = []
        for (index, row) in rows.enumerated() {
            guard !row.2 else { continue }
            kept.append((row.0 ?? 0, index, row.1))
        }
        kept.sort { lhs, rhs in
            if lhs.epoch != rhs.epoch { return lhs.epoch < rhs.epoch }
            if lhs.title != rhs.title { return lhs.title < rhs.title }
            return lhs.index < rhs.index
        }
        return kept.map { $0.index }
    }
}
