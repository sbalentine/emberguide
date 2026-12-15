import Foundation
public enum PlannerIdentifiers {
    public static func values(_ todoCourse: String?, _ nestedCourse: String?, _ course: String?, _ nestedID: String?, _ assignmentID: String?, _ id: String?) -> [String?] {
        let courseID = todoCourse ?? nestedCourse ?? course
        let assignment = nestedID ?? assignmentID ?? id
        return [courseID, assignment]
    }
}
