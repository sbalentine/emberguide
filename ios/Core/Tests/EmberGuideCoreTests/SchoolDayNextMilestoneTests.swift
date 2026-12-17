import XCTest
@testable import EmberGuideCore
final class SchoolDayNextMilestoneTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SchoolDayNextMilestone.day(days:[2,3,6],percent:50),3)
        XCTAssertNil(SchoolDayNextMilestone.day(days:[],percent:90))
    }
    func testEdgeCase() {
        XCTAssertEqual(SchoolDayNextMilestone.day(days: [1, 2, 3, 4], percent: 100), 4)
        XCTAssertEqual(SchoolDayNextMilestone.day(days: [5, 9], percent: 50), 5)
        XCTAssertNil(SchoolDayNextMilestone.day(days: [7], percent: 0))
        XCTAssertNil(SchoolDayNextMilestone.day(days: [7], percent: 101))
    }
}
