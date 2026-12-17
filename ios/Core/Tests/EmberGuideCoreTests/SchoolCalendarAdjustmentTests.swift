import XCTest
@testable import EmberGuideCore
final class SchoolCalendarAdjustmentTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SchoolCalendarAdjustment.delta(before:[1,2,3],after:[1,3,4,5],today:3),[-1,2])
        XCTAssertEqual(SchoolCalendarAdjustment.delta(before:[],after:[],today:0),[0,0])
    }
    func testEdgeCase() {
        XCTAssertEqual(SchoolCalendarAdjustment.delta(before: [2, 4, 6], after: [4, 6, 8], today: 4), [-1, 1])
        XCTAssertEqual(SchoolCalendarAdjustment.delta(before: [5, 5], after: [5, 6], today: 5), [0, 1])
    }
}
