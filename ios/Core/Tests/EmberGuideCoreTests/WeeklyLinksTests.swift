import XCTest
@testable import EmberGuideCore
final class WeeklyLinksTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(WeeklyLinks.indices(["Page","SubHeader","Discussion","Assignment","Quiz"]),[2,3,4])
        XCTAssertEqual(WeeklyLinks.indices(["SubHeader","Page","File"]),[1,2])
        XCTAssertEqual(WeeklyLinks.indices(["SubHeader"]),[])
    }
    func testOnlyRubyWorkTypesTakePrecedence() {
        XCTAssertEqual(WeeklyLinks.indices(["Exam","Announcement","Page","Quiz"]), [3])
        XCTAssertEqual(WeeklyLinks.indices(["Exam","Page","Announcement"]), [0,1,2])
    }
    func testEdgeCase() {
    XCTAssertEqual(WeeklyLinks.indices([]), [])
    XCTAssertEqual(WeeklyLinks.indices(["discussion", "Discussion", "Assignment"]), [1, 2])
}
}
