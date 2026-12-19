import Foundation

public enum SparkAssignmentChoices {
    public static func ids(rows: [(Int, Bool, String, Double?, Bool)]) -> [Int] {
        rows.compactMap { id, locked, state, score, excused in
            SparkEligibility.eligible(locked, state, score, excused) ? id : nil
        }
    }
}
