import Foundation
public enum ClosureLabels {
    public static func clean(_ labels: [String: String], overrides: [String: String]) -> [String: String]? {
        for (day, label) in labels {
            guard overrides[day] == "no_school" else { return nil }
            let trimmed = label.trimmingCharacters(in: .whitespacesAndNewlines)
            guard !trimmed.isEmpty else { return nil }
            guard label.count <= 120 else { return nil }
            guard !label.contains("\r") && !label.contains("\n") && !label.contains("|") else { return nil }
        }
        var result = [String: String]()
        for (day, label) in labels {
            result[day] = label.trimmingCharacters(in: .whitespacesAndNewlines)
        }
        return result
    }
}
