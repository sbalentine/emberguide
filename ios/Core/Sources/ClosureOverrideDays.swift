import Foundation
public enum ClosureOverrideDays {
    public static func days(overrides: [String: String]) -> [String] {
        return overrides
            .filter { $0.value == "no_school" }
            .map { $0.key }
            .sorted()
    }
}
