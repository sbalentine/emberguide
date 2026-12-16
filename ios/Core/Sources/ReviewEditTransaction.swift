import Foundation
public enum ReviewEditTransaction {
    public static func update(stamps: [String: String], key: String, eligible: Bool, hidden: Bool, unchanged: Bool, reviewed: Bool, now: String) -> [String: String]? {
        guard stamps[key] != nil, eligible, !hidden, unchanged else {
            return nil
        }
        var updated = stamps
        updated[key] = reviewed ? (updated[key] ?? now) : nil
        return updated
    }
}
