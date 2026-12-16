import Foundation
public enum SparkPageDayTitle {
    public static func title(page: String, item: String, parsed: String) -> String {
        return parsed.isEmpty ? item : page
    }
}
