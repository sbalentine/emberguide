import Foundation
public enum SparkInstructionIndent {
    public static func block(normalized: String, indent: String) -> String {
        guard !normalized.isEmpty else { return "" }
        let prefix = indent + "    "
        let lines = normalized.components(separatedBy: "\n").map { line in
            prefix + line
        }.joined(separator: "\n")
        return "\n" + indent + "  Instructions:\n" + lines
    }
}
