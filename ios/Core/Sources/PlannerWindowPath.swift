import Foundation

public enum PlannerWindowPath {
    public static func path(start: String, end: String) -> String {
        return "/api/v1/planner/items?start_date=\(start)&end_date=\(end)&filter=incomplete_items&per_page=100"
    }
}
