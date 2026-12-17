import Foundation
public enum RestoreDashboardPatch {
    public static func apply(previous: [String: String]?, cache: [String: String]?) -> [String: String]? {
        guard let cache = cache else { return previous }
        return cache.isEmpty ? nil : cache
    }
}
