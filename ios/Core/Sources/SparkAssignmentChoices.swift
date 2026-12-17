import Foundation

public enum SparkAssignmentChoices {
    public static func ids(rows: [(Int, Bool, String, Double?, Bool)]) -> [Int] {
        var result: [Int] = []
        for row in rows {
            let identifier = row.0
            let locked = row.1
            let workflowState = row.2
            let score = row.3
            let excused = row.4
            let openForAI = (!locked) && (workflowState != "graded") && (score == nil) && (!excused)
            if openForAI {
                result.append(identifier)
            }
        }
        return result
    }
}
