import XCTest
@testable import EmberGuideCore
final class PlannerWindowPathTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(PlannerWindowPath.path(start:"a",end:"b"),"/api/v1/planner/items?start_date=a&end_date=b&filter=incomplete_items&per_page=100")
        XCTAssertEqual(PlannerWindowPath.path(start:"c",end:"d"),"/api/v1/planner/items?start_date=c&end_date=d&filter=incomplete_items&per_page=100")
    }
    func testEdgeCase() {
    XCTAssertEqual(
        PlannerWindowPath.path(start: "", end: ""),
        "/api/v1/planner/items?start_date=&end_date=&filter=incomplete_items&per_page=100"
    )
}
}
