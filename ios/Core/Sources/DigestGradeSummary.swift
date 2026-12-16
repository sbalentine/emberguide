import Foundation

public enum DigestGradeSummary {
    public static func line(name: String, percent: Int, letter: String, notice: String?, error: String?) -> String {
        if let error = error {
            return "\(name): \(error)"
        }
        var result = "\(name): \(percent)% (\(letter))"
        if let notice = notice {
            result += " [\(notice)]"
        }
        return result
    }
}
