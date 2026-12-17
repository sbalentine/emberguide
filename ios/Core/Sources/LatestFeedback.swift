import Foundation

public enum LatestFeedback {
    public static func index(_ comments: [(text: String, time: Int?)]) -> Int? {
        var bestIndex: Int?
        var bestTime = Int.min
        for (i, comment) in comments.enumerated() {
            if comment.text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                continue
            }
            let stamp = comment.time ?? 0
            if bestIndex == nil || stamp > bestTime {
                bestTime = stamp
                bestIndex = i
            }
        }
        return bestIndex
    }
}
