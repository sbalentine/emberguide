import Foundation

public enum CalendarEscapes {
    public static func text(_ value: String?) -> String {
        var s = value ?? ""
        s = substitute(s, "\\n", "\n")
        s = substitute(s, "\\N", "\n")
        s = substitute(s, "\\,", ",")
        s = substitute(s, "\\;", ";")
        s = substitute(s, "\\\\", "\\")
        return s.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private static func substitute(_ input: String, _ target: String, _ replacement: String) -> String {
        guard !target.isEmpty else { return input }
        return input.replacingOccurrences(of: target, with: replacement)
    }
}
