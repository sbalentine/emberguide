import XCTest
@testable import EmberGuideCore
final class ParityCoursePointsBreakdownTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CoursePointsBreakdown.totals(rows:[(2.5,5.0),(0.5,2.5)]), ["earned":3.0,"possible":7.5]) }
    func testBoundary1() { XCTAssertEqual(CoursePointsBreakdown.totals(rows:[(7.5,5.0)]), ["earned":7.5,"possible":5.0]) }
}
