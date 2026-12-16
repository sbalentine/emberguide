import Foundation
public enum JournalAllocation {
    public static func ids(next: Int, count: Int) -> [Int]? {
        guard count >= 0, count <= 10_000 else { return nil }
        guard next <= Int.max - count else { return nil }
        var cursor = next
        var result = [Int]()
        result.reserveCapacity(count)
        while result.count < count {
            result.append(cursor)
            cursor += 1
        }
        return result
    }
}
