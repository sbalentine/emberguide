import XCTest
@testable import EmberGuideCore
final class SchoolDayCountsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SchoolDayCounts.summary(days:[1,3,5],today:3),[1,2,3])
        XCTAssertEqual(SchoolDayCounts.summary(days:[],today:2),[0,0,0])
    }
    func testEdgeCase() {
    XCTAssertEqual(SchoolDayCounts.summary(days: [-4, 0, 7, 7], today: 7), [2, 2, 4])
    XCTAssertEqual(SchoolDayCounts.summary(days: [9], today: 9), [0, 1, 1])
    XCTAssertEqual(SchoolDayCounts.summary(days: [1, 2, 3], today: 0), [0, 3, 3])
}
}
