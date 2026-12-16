import Foundation
public enum SparkConversationLookup {
    public static func index(id: String?, validFormat: Bool, keys: [String]) -> Int? {
        guard let id = id, validFormat else { return nil }
        return keys.firstIndex(of: id)
    }
}
