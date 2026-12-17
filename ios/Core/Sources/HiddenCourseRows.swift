import Foundation

public enum HiddenCourseRows {
    public static func visible(_ ids: [String?], hidden: Set<String>) -> [Int] {
        var result = [Int]()
        for (index, id) in ids.enumerated() where !hidden.contains(id ?? "") {
            result.append(index)
        }
        return result
    }
}
