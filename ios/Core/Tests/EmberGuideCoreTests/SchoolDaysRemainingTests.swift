import XCTest
@testable import EmberGuideCore
final class SchoolDaysRemainingTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SchoolDaysRemaining.remaining(days:[1,2,3],today:2),[2,3])
        XCTAssertEqual(SchoolDaysRemaining.remaining(days:[1,2],today:4),[])
    }
    func testEdgeCase() {
    XCTAssertEqual(SchoolDaysRemaining.remaining(days: [7, 3, 5], today: 4), [5, 7])
    XCTAssertEqual(SchoolDaysRemaining.remaining(days: [], today: 1), [])
}
}
