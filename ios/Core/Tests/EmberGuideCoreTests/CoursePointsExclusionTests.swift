import XCTest
@testable import EmberGuideCore
final class CoursePointsExclusionTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CoursePointsExclusion.without(rows:[(1,0,2),(2,3,4)],excluded:[1]),75)
        XCTAssertNil(CoursePointsExclusion.without(rows:[(1,2,3)],excluded:[1]))
    }
    func testEdgeCase() {
    XCTAssertEqual(CoursePointsExclusion.without(rows: [(3, 1, 2)], excluded: []), 50)
    XCTAssertNil(CoursePointsExclusion.without(rows: [], excluded: []))
    XCTAssertEqual(CoursePointsExclusion.without(rows: [(1, 2, 3), (2, 1, 3)], excluded: [1]), 33.3)
}
}
