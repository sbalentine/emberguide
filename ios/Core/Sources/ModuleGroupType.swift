import Foundation
public enum ModuleGroupType {
    public static func kind(level: Int, children: [(Int, Bool)]) -> String {
        if let first = children.first, first.0 > level {
            return "section"
        }
        if children.isEmpty || children.filter({ $0.1 }).count >= 2 {
            return "note"
        }
        return "section"
    }
}
