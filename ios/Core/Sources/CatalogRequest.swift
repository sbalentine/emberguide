import Foundation
public enum CatalogRequest {
    public static func path(course: String) -> String {
        return "/api/v1/courses/\(course)/assignments?include%5B%5D=submission&order_by=due_at&per_page=100"
    }
}
