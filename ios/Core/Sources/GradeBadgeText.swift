import Foundation
public enum GradeBadgeText {
    public static func text(percent: String?, letter: String, label: String?) -> String? {
        guard let percent = percent else { return nil }
        let prefix = label ?? "\(percent)%"
        return "\(prefix) · \(letter)"
    }
}
