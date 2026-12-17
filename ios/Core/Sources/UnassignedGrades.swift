import Foundation
public enum UnassignedGrades {
    public static func indices(categories: [String?], known: [String]) -> [Int] {
        var result: [Int] = []
        for (index, category) in categories.enumerated() {
            if let category = category, known.contains(category) {
                continue
            }
            result.append(index)
        }
        return result
    }
}
