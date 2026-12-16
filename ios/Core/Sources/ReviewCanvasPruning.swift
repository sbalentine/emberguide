import Foundation
public enum ReviewCanvasPruning {
    public static func remove(grades: [String], current: [String], hidden: [String]) -> [String] {
        let currentKeys = Set(current)
        let hiddenKeys = Set(hidden)
        var result: [String] = []
        for key in grades where !currentKeys.contains(key) && !hiddenKeys.contains(key) {
            result.append(key)
        }
        return result
    }
}
