import XCTest
@testable import EmberGuideCore
final class DashboardRequestPathTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DashboardRequestPath.path(section:"profile"),"/api/v1/users/self/profile")
        XCTAssertNil(DashboardRequestPath.path(section:"foo"))
        XCTAssertEqual(DashboardRequestPath.path(section:"missing"),"/api/v1/users/self/missing_submissions?per_page=100")
    }
    func testEdgeCase() {
    XCTAssertEqual(DashboardRequestPath.path(section: "courses"), "/api/v1/courses?enrollment_state=active&per_page=100")
    XCTAssertNil(DashboardRequestPath.path(section: ""))
}
}
