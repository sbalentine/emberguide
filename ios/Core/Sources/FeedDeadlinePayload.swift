import Foundation
public enum FeedDeadlinePayload {
    public static func fields(known: Bool, old: String?, new: String?) -> [String: String]? {
        guard known else { return nil }
        guard old != new else { return nil }
        var payload: [String: String] = [:]
        if let previous = old {
            payload["previous_due_at"] = previous
        }
        if let upcoming = new {
            payload["due_at"] = upcoming
        }
        return payload.isEmpty ? nil : payload
    }
}
