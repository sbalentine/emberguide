import Foundation
public enum SparkLinkedPageText {
    public static func lines(title: String, url: String, block: String, error: String?) -> [String] {
        var result: [String] = []
        result.append("Linked class page: \(title) (\(url))\(block)")
        if let error = error {
            result.append("  \(error)")
        }
        return result
    }
}
