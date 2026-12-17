import Foundation

public enum ClassificationBatch {
    public static func chunks(ids: [String]) -> [[String]] {
        guard !ids.isEmpty else { return [] }
        let batchSize = 20
        var batches: [[String]] = []
        var index = 0
        while index < ids.count {
            let end = Swift.min(index + batchSize, ids.count)
            batches.append(Array(ids[index..<end]))
            index = end
        }
        return batches
    }
}
