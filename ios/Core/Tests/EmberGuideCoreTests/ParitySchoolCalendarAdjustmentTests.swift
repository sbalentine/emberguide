import XCTest
@testable import EmberGuideCore
final class ParitySchoolCalendarAdjustmentTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SchoolCalendarAdjustment.delta(before:[], after:[1,2,3], today:0), [0,3]) }
    func testBoundary1() { XCTAssertEqual(SchoolCalendarAdjustment.delta(before:[1,2,3,4], after:[2,4,6], today:5), [-2,1]) }
}
