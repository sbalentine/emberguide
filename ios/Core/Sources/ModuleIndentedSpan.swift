import Foundation

public enum ModuleIndentedSpan {
    public static func indices(depth: [Int], header: Int) -> [Int] {
        guard header >= 0, !depth.isEmpty else { return [] }
        var collected: [Int] = []
        var cursor = 1
        while cursor < depth.count {
            guard depth[cursor] > header else { break }
            collected.append(cursor)
            cursor += 1
        }
        return collected
    }
}
