import Foundation

public enum CatalogPreviousIndex {
    public static func map(ids: [String]) -> [String: Int] {
        var lastIndexByID: [String: Int] = [:]
        for (position, identifier) in ids.enumerated() {
            lastIndexByID[identifier] = position
        }
        return lastIndexByID
    }
}
