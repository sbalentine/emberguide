import Foundation

public enum DashboardRequestPath {
    public static func path(section: String) -> String? {
        switch section {
        case "profile":
            return "/api/v1/users/self/profile"
        case "courses":
            return "/api/v1/courses?enrollment_state=active&per_page=100"
        case "grades":
            return "/api/v1/users/self/graded_submissions?include%5B%5D=assignment&only_current_enrollments=true&only_published_assignments=true&per_page=100"
        case "missing":
            return "/api/v1/users/self/missing_submissions?per_page=100"
        case "upcoming":
            return "/api/v1/users/self/upcoming_events?per_page=100"
        default:
            return nil
        }
    }
}
