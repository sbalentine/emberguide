import Foundation

public enum CanvasHiddenCollections {
    public static func filter(data: [String: [String]], hidden: [String]) -> [String: [String]] {
        var result = data
        for collection in ["grades", "missing", "upcoming"] {
            let items = data[collection] ?? []
            result[collection] = items.filter { item in !hidden.contains(item) }
        }
        return result
    }
}
