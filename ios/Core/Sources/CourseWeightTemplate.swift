import Foundation
public enum CourseWeightTemplate {
    public static func copy(rows: [(String, String, Double)], ids: [String]) -> [String: String]? {
        guard rows.count == ids.count else { return nil }
        let assignmentIDs = Set(rows.map { $0.0 })
        var seen = Set<String>()
        var result: [String: String] = [:]
        for (index, row) in rows.enumerated() {
            let targetID = ids[index]
            guard !seen.contains(targetID) else { return nil }
            guard !assignmentIDs.contains(targetID) else { return nil }
            seen.insert(targetID)
            let name = row.1.trimmingCharacters(in: .whitespacesAndNewlines)
            guard !name.isEmpty, name.count <= 80, row.2.isFinite, row.2 >= 0, row.2 <= 100 else { return nil }
            result[targetID] = name
        }
        return result
    }
}
