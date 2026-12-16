import Foundation
public enum CalendarUntilCutoff {
    public static func days(candidates: [Int], until: Int?, countProvided: Bool) -> [Int] {
        var result: [Int] = []
        for candidate in candidates {
            if let cutoff = until, candidate > cutoff {
                break
            }
            result.append(candidate)
            if !countProvided && until == nil {
                break
            }
        }
        return result
    }
}
