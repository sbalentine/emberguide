import XCTest
@testable import EmberGuideCore
final class ParityCoursePointsExclusionTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CoursePointsExclusion.without(rows:[(1,2,3),(2,1,3)], excluded:[2]), 66.7) }
    func testBoundary1() { XCTAssertNil(CoursePointsExclusion.without(rows:[(1,5,0)], excluded:[])) }
}
