import Foundation
public enum AchievementGrades {
    public static func indices(_ grades: [(Int?, Int?, Bool, Bool, Double?, Double?)]) -> [Int] {
        var eligible: [(timestamp: Int, index: Int)] = []
        for (index, entry) in grades.enumerated() {
            let (graded, due, excused, omitted, score, possible) = entry
            if excused || omitted { continue }
            guard let recorded = graded ?? due else { continue }
            guard let possible = possible, possible > 0, score != nil else { continue }
            eligible.append((recorded, index))
        }
        return eligible.sorted { lhs, rhs in
            lhs.timestamp == rhs.timestamp ? lhs.index > rhs.index : lhs.timestamp > rhs.timestamp
        }.map { $0.index }
    }
}
