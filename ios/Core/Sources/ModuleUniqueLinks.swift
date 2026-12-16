import Foundation

public enum ModuleUniqueLinks {
    public static func indices(urls: [String]) -> [Int] {
        var seen = Set<String>()
        var result: [Int] = []
        result.reserveCapacity(urls.count)
        for (index, url) in urls.enumerated() where seen.insert(url).inserted {
            result.append(index)
        }
        return result
    }
}
