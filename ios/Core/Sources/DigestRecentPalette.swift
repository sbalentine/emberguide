import Foundation
public enum DigestRecentPalette {
    public static func colors(percent: Double?) -> [String] {
        guard let percent = percent else {
            return ["#f4f2ff", "#121020", "#29263d"]
        }
        if percent >= 100 {
            return ["#ffc96b", "#211c14", "#64502b"]
        }
        if percent < 70 {
            return ["#ff7085", "#251319", "#6d2f3a"]
        }
        return ["#f4f2ff", "#121020", "#29263d"]
    }
}
