import Foundation
public enum FeedNewComments {
    public static func changes(old: [String]?, comments: [[String: String]]) -> [[String: String]] {
        guard let previous = old else { return [] }
        let known = Set(previous)
        var results: [[String: String]] = []
        for comment in comments {
            guard let identifier = comment["id"], !known.contains(identifier) else { continue }
            var payload: [String: String] = ["comment_id": identifier]
            if let body = comment["comment"] {
                payload["comment"] = body
            }
            if let author = comment["author_name"] {
                payload["author_name"] = author
            }
            results.append(payload)
        }
        return results
    }
}
