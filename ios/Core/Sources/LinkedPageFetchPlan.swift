import Foundation

public enum LinkedPageFetchPlan {
    public static func paths(links: [String?], age: [String: Int], prefetched: [String]) -> [String] {
        var result: [String] = []
        var seen: Set<String> = []
        for link in links {
            guard let path = link else { continue }
            if seen.contains(path) { continue }
            seen.insert(path)
            if prefetched.contains(path) { continue }
            if let saved = age[path], saved < 3600 { continue }
            result.append(path)
        }
        return result
    }
}
