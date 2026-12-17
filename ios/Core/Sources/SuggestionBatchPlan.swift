import Foundation
public enum SuggestionBatchPlan {
    public static let maximumBatchSize = 20

    public static func batches(ids: [String], size: Int) -> [[String]] {
        let capped = min(size, maximumBatchSize)
        guard capped > 0 else { return [] }
        var result: [[String]] = []
        var index = 0
        while index < ids.count {
            let end = Swift.min(index + capped, ids.count)
            result.append(Array(ids[index..<end]))
            index = end
        }
        return result
    }
}
