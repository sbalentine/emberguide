import Foundation
public enum DigestWorkSections {
    public static func lines(missing: [String], today: [String], tomorrow: [String]) -> [String] {
        var lines: [String] = ["", "MISSING WORK"]
        if missing.isEmpty {
            lines.append("No missing work.")
        } else {
            for assignment in missing {
                lines.append(digestAssignmentText(assignment))
            }
        }

        let sections: [(String, [String])] = [("DUE TODAY", today), ("DUE TOMORROW", tomorrow)]
        for (title, assignments) in sections {
            lines.append("")
            lines.append(title)
            if assignments.isEmpty {
                lines.append("Nothing due.")
            } else {
                for assignment in assignments {
                    lines.append(digestAssignmentText(assignment))
                }
            }
        }
        return lines
    }

    private static func digestAssignmentText(_ assignment: String) -> String {
        return assignment
    }
}
