import Foundation
public enum SparkSourceLimits {
    public static func valid(sources: [(Int, String)], maxCount: Int, maxText: Int) -> Bool {
        guard sources.count <= maxCount else { return false }
        for source in sources {
            let (id, text) = source
            guard id > 0 else { return false }
            guard text.unicodeScalars.count <= maxText else { return false }
        }
        return true
    }
}
