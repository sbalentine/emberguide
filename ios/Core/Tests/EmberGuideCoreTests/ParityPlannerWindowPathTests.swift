import XCTest
@testable import EmberGuideCore
final class ParityPlannerWindowPathTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(PlannerWindowPath.path(start:"2024-01-31T12:00:00Z", end:"2024-05-01T12:00:00Z"), "/api/v1/planner/items?start_date=2024-01-31T12:00:00Z&end_date=2024-05-01T12:00:00Z&filter=incomplete_items&per_page=100") }
    func testBoundary1() { XCTAssertEqual(PlannerWindowPath.path(start:"2024-02-29T23:59:59Z", end:"2024-03-01T00:00:00Z"), "/api/v1/planner/items?start_date=2024-02-29T23:59:59Z&end_date=2024-03-01T00:00:00Z&filter=incomplete_items&per_page=100") }
}
