import Foundation
public enum AssignmentDestination {
    public static func route(content: Bool, url: String?) -> String {
        if content {
            return "instructions"
        }
        if url != nil {
            return "canvas"
        }
        return "plain"
    }
}
