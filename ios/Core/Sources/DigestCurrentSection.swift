import Foundation
public enum DigestCurrentSection {
    public static func lines(rows: [String]) -> [String] {
        var lines: [String] = ["CURRENT GRADES"]

        if rows.isEmpty {
            lines.append("No graded assignments yet.")
        } else {
            for row in rows {
                lines.append(row)
            }
        }

        return lines
    }
}
