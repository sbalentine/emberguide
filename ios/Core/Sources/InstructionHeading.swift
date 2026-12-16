import Foundation
public enum InstructionHeading {
    public static func title(block: String) -> String? {
        let marker = "## "
        guard block.hasPrefix(marker) else { return nil }
        return block.dropFirst(marker.count).trimmingCharacters(in: .whitespacesAndNewlines)
    }
}
