import Foundation

public enum InstructionEmptyState {
    public static let emptyMessage =
        "No written instructions saved. Open it in Canvas for files or embedded content."

    public static func message(blocks: [String]) -> String? {
        let hasContent = blocks.contains { !$0.isEmpty }
        return hasContent ? nil : emptyMessage
    }
}
