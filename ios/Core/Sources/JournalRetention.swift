import Foundation
public enum JournalRetention {
    public static func ids(_ previous: [Int], nextID: Int, incoming: Int, limit: Int) -> [Int] {
        guard incoming > 0 else { return previous }
        var result = previous
        for offset in 0..<incoming {
            result.append(nextID + offset)
        }
        return Array(result.suffix(limit))
    }
}
