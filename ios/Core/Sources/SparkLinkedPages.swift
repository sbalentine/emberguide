import Foundation
public enum SparkLinkedPages {
    public static func urls(groups: [[String]]) -> [String] {
        var seen = Set<String>()
        var result: [String] = []
        for group in groups {
            for page in group {
                if seen.insert(page).inserted {
                    result.append(page)
                }
            }
        }
        return result
    }
}
