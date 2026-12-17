import Foundation

public enum SparkInstructionLines {
    public static func normalize(text:String) -> String {
        text.split(whereSeparator: { $0.isNewline }).compactMap { raw -> String? in
            let line = raw.split(whereSeparator: { $0 == " " || $0 == "\t" }).joined(separator: " ")
            guard !line.isEmpty, line != "[Image]" else { return nil }
            guard line.first == "#", line.count > 1 else { return line }
            let heading = line.drop(while: { $0 == "#" || $0 == " " })
            return heading.isEmpty ? "#:" : String(heading) + ":"
        }.joined(separator: "\n")
    }
}
