import Foundation
public enum BackupCalendarShape {
    public static func valid(types: [String: String]) -> Bool {
        let feedType = types["feed_url"] ?? "string"
        let keywordsType = types["excluded_keywords"] ?? "array"
        return feedType == "string" && keywordsType == "array"
    }
}
