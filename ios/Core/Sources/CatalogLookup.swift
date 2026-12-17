import Foundation
public enum CatalogLookup {
    public static func index(course: String, id: String, rows: [(String, String)]) -> Int? {
        guard !course.isEmpty, !id.isEmpty else { return nil }
        return rows.firstIndex { $0.0 == course && $0.1 == id }
    }
}
