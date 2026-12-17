import Foundation

public enum PlannerCommentSnippet {
    public static func preview(text: String, limit: Int) -> String? {
        guard limit > 0 else { return nil }
        var collapsed = ""
        var pendingSpace = false
        for character in text {
            switch character {
            case " ", "\t", "\n", "\r":
                pendingSpace = !collapsed.isEmpty
            default:
                if pendingSpace {
                    collapsed.append(" ")
                    pendingSpace = false
                }
                collapsed.append(character)
            }
        }
        guard !collapsed.isEmpty else { return nil }
        if collapsed.count <= limit { return collapsed }
        return String(collapsed.prefix(limit))
    }
}
