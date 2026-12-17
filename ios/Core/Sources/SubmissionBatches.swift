import Foundation

public enum SubmissionBatches {
    public static let maxBatchSize = 50

    public static func chunks(ids: [String]) -> [[String]] {
        var seen = Set<String>()
        var unique: [String] = []
        unique.reserveCapacity(ids.count)
        for id in ids where !seen.contains(id) {
            seen.insert(id)
            unique.append(id)
        }
        guard !unique.isEmpty else { return [] }
        var batches: [[String]] = []
        var start = 0
        while start < unique.count {
            let end = Swift.min(start + SubmissionBatches.maxBatchSize, unique.count)
            batches.append(Array(unique[start..<end]))
            start = end
        }
        return batches
    }
}
