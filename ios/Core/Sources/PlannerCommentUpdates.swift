import Foundation
public enum PlannerCommentUpdates {
    public static func unread(latest: [Int: Int], seen: [Int: Int]) -> [Int] {
        latest.filter { entry in
            guard let seenTimestamp = seen[entry.key] else { return true }
            return entry.value > seenTimestamp
        }
        .sorted { lhs, rhs in
            if lhs.value != rhs.value { return lhs.value > rhs.value }
            return lhs.key > rhs.key
        }
        .map { $0.key }
    }
}
