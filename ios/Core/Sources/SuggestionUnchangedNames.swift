import Foundation

public enum SuggestionUnchangedNames {
    public static func eligible(request: [String: String], current: [String: String], manual: [String: String]) -> [String] {
        var result: [String] = []
        for (key, category) in current {
            if manual[key] != nil { continue }
            guard let original = request[key] else { continue }
            if category == original {
                result.append(key)
            }
        }
        return result.sorted()
    }
}
