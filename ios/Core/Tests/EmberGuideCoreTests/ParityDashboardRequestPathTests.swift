import XCTest
@testable import EmberGuideCore
final class ParityDashboardRequestPathTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(DashboardRequestPath.path(section:"grades"), "/api/v1/users/self/graded_submissions?include%5B%5D=assignment&only_current_enrollments=true&only_published_assignments=true&per_page=100") }
    func testBoundary1() { XCTAssertEqual(DashboardRequestPath.path(section:"upcoming"), "/api/v1/users/self/upcoming_events?per_page=100") }
}
