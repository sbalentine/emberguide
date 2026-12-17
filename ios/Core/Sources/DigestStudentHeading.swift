import Foundation
public enum DigestStudentHeading {
    public static func lines(name: String, date: String) -> [String] {
        var result: [String] = []
        result.append("Daily Digest for \(name) for \(date)")
        result.append("")
        return result
    }
}
