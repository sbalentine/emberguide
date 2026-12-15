import Foundation
public enum ModuleCourseList {
    public static func visible(_ ids: [String]) -> [String] {
        ids.filter { !$0.hasPrefix("manual-") }
    }
}
