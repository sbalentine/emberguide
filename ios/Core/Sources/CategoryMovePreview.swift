import Foundation

public enum CategoryMovePreview {
    public static func move(groups: [Int: String], selection: [Int], to: String?) -> [Int: String] {
        var result: [Int: String] = [:]
        let selected = Set(selection)
        for (key, value) in groups where !selected.contains(key) {
            result[key] = value
        }
        if let target = to {
            for key in selection {
                result[key] = target
            }
        }
        return result
    }
}
