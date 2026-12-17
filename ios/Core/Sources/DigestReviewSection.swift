import Foundation
public enum DigestReviewSection {
    public static func lines(rows: [(String, String?)]) -> [String] {
        var result: [String] = ["", "UNREVIEWED GRADES"]
        if rows.isEmpty {
            result.append("No unreviewed grades below 70%.")
        } else {
            result.append("Grades below 70% stay on this list until reviewed on the EmberGuide dashboard.")
            for (name, url) in rows {
                result.append(name)
                if let url = url {
                    result.append("  \(url)")
                }
            }
        }
        return result
    }
}
