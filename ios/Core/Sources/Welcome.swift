import Foundation
public enum Welcome {
    public static func greeting(_ hour: Int, _ short: String?, _ full: String?) -> String {
        let period: String
        switch hour {
        case 0..<12:
            period = "Good morning"
        case 12..<17:
            period = "Good afternoon"
        default:
            period = "Good evening"
        }
        let source = short ?? full
        var name = "there"
        if let source = source {
            let tokens = source.split(maxSplits: Int.max, omittingEmptySubsequences: true) { $0.isWhitespace }
            if let first = tokens.first {
                name = String(first)
            }
        }
        return "\(period), \(name)!"
    }
}
