import Foundation
public enum SparkSourceAttribution {
    public static func links(rows: [[String: String]]) -> [[String: String]] {
        let allowedKeys: Set<String> = ["id", "title", "url"]
        return rows.map { row in
            var filtered: [String: String] = [:]
            for (key, value) in row where allowedKeys.contains(key) {
                filtered[key] = value
            }
            return filtered
        }
    }
}
