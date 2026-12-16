import Foundation
public enum DigestRecentSection {
    public static func lines(rows: [String]) -> [String] {
        var result: [String] = ["", "GRADES POSTED IN THE LAST 7 DAYS"]
        if rows.isEmpty {
            result.append("No grades posted.")
        } else {
            result.append(contentsOf: rows)
        }
        return result
    }
}
