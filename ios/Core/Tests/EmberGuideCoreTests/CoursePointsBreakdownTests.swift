import XCTest
@testable import EmberGuideCore
final class CoursePointsBreakdownTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CoursePointsBreakdown.totals(rows:[(5,4),(0,2)]),["earned":5,"possible":6])
        XCTAssertEqual(CoursePointsBreakdown.totals(rows:[]),["earned":0,"possible":0])
    }
    func testEdgeCase() {
        let result = CoursePointsBreakdown.totals(rows: [(-3, 6), (3, 6)])
        XCTAssertEqual(result["earned"]!, 0, accuracy: 1e-9)
        XCTAssertEqual(result["possible"]!, 12, accuracy: 1e-9)
        XCTAssertNil(result["percentage"])
    }
}
