import Foundation
public enum DigestTodayDeduplication {
    public static func indices(rows: [(Int, Int?, String, Bool)]) -> [Int] {
        var seen = Set<String>()
        var result: [Int] = []
        for (index, row) in rows.enumerated() {
            let (courseID, assignmentID, name, complete) = row
            if complete { continue }
            let identifier = assignmentID.map { String($0) } ?? name
            let key = "\(courseID):\(identifier)"
            if seen.insert(key).inserted {
                result.append(index)
            }
        }
        return result
    }
}
