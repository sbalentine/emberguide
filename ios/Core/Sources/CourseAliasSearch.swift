import Foundation

public enum CourseAliasSearch {
    public static func ids(original: [String: String], aliases: [String: String], query: String) -> [String] {
        let needle = query.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        var matched: [String] = []
        for (key, value) in original where !value.isEmpty {
            let aliasValue = aliases[key] ?? ""
            let originalHit = value.lowercased().contains(needle)
            let aliasHit = !aliasValue.isEmpty && aliasValue.lowercased().contains(needle)
            if needle.isEmpty || originalHit || aliasHit {
                matched.append(key)
            }
        }
        return matched.sorted()
    }
}
