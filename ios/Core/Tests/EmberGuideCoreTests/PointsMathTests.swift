import XCTest
@testable import EmberGuideCore
final class PointsMathTests: XCTestCase {
    func testContract() {
        XCTAssertNil(PointsMath.percent(1,0))
        XCTAssertEqual(PointsMath.percent(2,3),66.7)
        XCTAssertEqual(PointsMath.percent(11,10),110)
        XCTAssertNil(PointsMath.percent(nil,5))
    }
    func testEdgeCase() {
    XCTAssertEqual(PointsMath.percent(2, 3), 66.7)
    XCTAssertEqual(PointsMath.percent(11, 10), 110)
    XCTAssertNil(PointsMath.percent(1, 0))
    XCTAssertNil(PointsMath.percent(nil, 5))
    XCTAssertNil(PointsMath.percent(5, nil))
    XCTAssertNil(PointsMath.percent(5, -2))
    XCTAssertEqual(PointsMath.percent(0, 5), 0)
    XCTAssertEqual(PointsMath.percent(1, 3), 33.3)
}
}
