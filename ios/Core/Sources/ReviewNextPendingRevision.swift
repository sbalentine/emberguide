import Foundation

public enum ReviewNextPendingRevision {
    public static func next(ordered: [Int], reviewed: [Int], after: Int?) -> Int? {
        let reviewedSet = Set(reviewed)
        let pending = ordered.filter { $0 != after && !reviewedSet.contains($0) }
        guard let cursor = after else { return pending.first }
        guard let index = ordered.firstIndex(of: cursor) else { return pending.first }
        let rotated = Array(ordered[(index + 1)...] + ordered[...(index)])
        return rotated.first { $0 != cursor && !reviewedSet.contains($0) }
    }
}
