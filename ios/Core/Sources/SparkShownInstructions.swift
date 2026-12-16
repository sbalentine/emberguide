import Foundation
public enum SparkShownInstructions {
    public static func keys(course: String, rows: [(String?, String)]) -> [String] {
        var seen = Set<String>()
        var result: [String] = []
        for (id, text) in rows {
            guard let id = id, !text.isEmpty else { continue }
            let key = "\(course):\(id)"
            if seen.insert(key).inserted {
                result.append(key)
            }
        }
        return result
    }
}
