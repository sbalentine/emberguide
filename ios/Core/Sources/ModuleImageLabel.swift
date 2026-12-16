import Foundation

public enum ModuleImageLabel {
    public static func text(alt: String?) -> String {
        guard let alt = alt, !alt.isEmpty else {
            return "[Image]"
        }
        return "[Image: \(alt)]"
    }
}
