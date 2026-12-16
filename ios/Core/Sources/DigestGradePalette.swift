import Foundation
public enum DigestGradePalette {
    public static func colors(letter: String?) -> [String] {
        let key: String
        if let letter = letter, let first = letter.first {
            key = String(first)
        } else {
            key = ""
        }
        switch key {
        case "A": return ["#4fd6a0", "#11221f", "#285746"]
        case "B": return ["#58a6ff", "#101d2d", "#284f78"]
        case "C": return ["#ffc96b", "#211c14", "#64502b"]
        case "D": return ["#ff8a5b", "#241711", "#6d3825"]
        case "F": return ["#ff7085", "#251319", "#6d2f3a"]
        default: return ["#9b98b2", "#121020", "#29263d"]
        }
    }
}
