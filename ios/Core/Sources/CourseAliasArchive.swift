import Foundation
public enum CourseAliasArchive {
    public static func pairs(names: [String: String]) -> [[String]] {
        return names.keys.sorted { lhs, rhs in
            scalarLess(lhs, rhs)
        }.map { key in
            [key, names[key] ?? ""]
        }
    }

    private static func scalarLess(_ lhs: String, _ rhs: String) -> Bool {
        let left = Array(lhs.unicodeScalars)
        let right = Array(rhs.unicodeScalars)
        var index = 0
        while index < left.count, index < right.count {
            if left[index].value != right[index].value {
                return left[index].value < right[index].value
            }
            index += 1
        }
        return left.count < right.count
    }
}
