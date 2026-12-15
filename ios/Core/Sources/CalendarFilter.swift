import Foundation
public enum CalendarFilter {
    public static func visible(_ title: String, _ description: String?, _ location: String?, _ excluded: [String]) -> Bool {
        let keywords = excluded.map { $0.lowercased() }
        if keywords.isEmpty {
            return true
        }
        let searchable = [title, description ?? "", location ?? ""].joined(separator: " ").lowercased()
        return !keywords.contains { searchable.contains($0) }
    }
}
