import Foundation
public enum CustomGradeSelection {
    public static func indices(courses: [String], visible: [String]) -> [Int] {
        let visibleSet = Set(visible)
        var result: [Int] = []
        for (index, course) in courses.enumerated() where visibleSet.contains(course) {
            result.append(index)
        }
        return result
    }
}
