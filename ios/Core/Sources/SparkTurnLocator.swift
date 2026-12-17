import Foundation

public enum SparkTurnLocator {
    public static func index(ids: [String], target: String) -> Int? {
        ids.firstIndex(of: target)
    }
}
