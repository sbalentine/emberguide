import Foundation
public enum DigestSparkSection {
    public static func lines(error: String?, bullets: [String], source: String) -> [String] {
        var lines: [String] = []
        lines.append(contentsOf: ["TODAY AT A GLANCE", "Spark overview based on saved school data"])
        if let error = error {
            lines.append(error)
        } else {
            lines.append(contentsOf: bullets.map { "- \($0)" })
            lines.append(source)
        }
        lines.append("")
        return lines
    }
}
