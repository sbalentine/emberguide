import Foundation
public enum ExcludedDayReasons {
    public static func labels(manual: Bool, label: String?, reasons: [String]) -> [String] {
        if manual {
            return [label ?? "Manual no-school override"]
        }
        var unique: [String] = []
        for reason in reasons where !unique.contains(reason) {
            unique.append(reason)
        }
        return unique
    }
}
