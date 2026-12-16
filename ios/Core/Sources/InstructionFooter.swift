import Foundation
public enum InstructionFooter {
    public static func labels(hasURL: Bool, date: String?, time: String?) -> [String] {
        var result: [String] = []
        if hasURL {
            result.append("Open in Canvas")
        }
        if let date = date, let time = time {
            result.append("Saved \(date) · \(time)")
        }
        return result
    }
}
