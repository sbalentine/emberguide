import Foundation

public enum WeightEditorUnassigned {
    public static func keys(graded: [String], mapping: [String: String], ids: [String]) -> [String] {
        let known = Set(ids)
        var result: [String] = []
        for key in graded {
            if let category = mapping[key], known.contains(category) {
                continue
            }
            result.append(key)
        }
        return result
    }
}
