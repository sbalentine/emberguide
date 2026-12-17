import Foundation
public enum MissingStreakRecord {
    public static func best(days: [Int?]) -> Int {
        var longest = 0
        var current = 0
        for entry in days {
            guard let count = entry else {
                current = 0
                continue
            }
            if count == 0 {
                current += 1
                if current > longest { longest = current }
            } else {
                current = 0
            }
        }
        return longest
    }
}
