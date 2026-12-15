import Foundation
public enum MissingChanges {
    public static func events(_ previous: [String]?, _ current: [String]) -> [String] {
        guard let previous = previous else { return [] }
        let previousKeys = dedupe(previous)
        let currentKeys = dedupe(current)
        let previousSet = Set(previousKeys)
        let currentSet = Set(currentKeys)
        var result: [String] = []
        for key in currentKeys where !previousSet.contains(key) {
            result.append("assignment_missing:\(key)")
        }
        for key in previousKeys where !currentSet.contains(key) {
            result.append("assignment_no_longer_missing:\(key)")
        }
        return result
    }

    private static func dedupe(_ keys: [String]) -> [String] {
        var seen = Set<String>()
        var ordered: [String] = []
        for key in keys where seen.insert(key).inserted {
            ordered.append(key)
        }
        return ordered
    }
}
