import Foundation

public enum LinkedPageFallback {
    public static func record(saved: [String: String]?, url: String, label: String) -> [String: String] {
        var result = saved ?? ["url": url, "title": label]
        result["error"] = "Could not refresh this linked page. Open it in Canvas or try refreshing again."
        return result
    }
}
