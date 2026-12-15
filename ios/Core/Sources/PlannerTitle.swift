import Foundation
public enum PlannerTitle {
    public static func title(_ todo: String?, _ assignment: String?, _ name: String?, _ title: String?) -> String {
        if let todo = todo { return todo }
        if let assignment = assignment { return assignment }
        if let name = name { return name }
        if let title = title { return title }
        return "Untitled Assignment"
    }
}
