import Foundation
public enum SparkInstructionReference {
    public static func suffix(course: String, id: String, shown: [String], block: String) -> String {
        let key = "\(course):\(id)"
        if shown.contains(key) {
            return "\n  Instructions: listed under This week in class."
        }
        return block
    }
}
