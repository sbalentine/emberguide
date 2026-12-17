import Foundation
public enum DigestRecentRow {
    public static func line(title: String, course: String, score: String, possible: String, date: String, url: String?) -> String {
        let gradeLine = "\(title) - \(course): \(score)/\(possible) (\(date))"
        if let url = url {
            return "\(gradeLine)\n  \(url)"
        }
        return gradeLine
    }
}
