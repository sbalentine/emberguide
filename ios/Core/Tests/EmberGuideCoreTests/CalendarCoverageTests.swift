import XCTest
@testable import EmberGuideCore
final class CalendarCoverageTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CalendarCoverage.spans([],start:1,end:5),false)
        XCTAssertEqual(CalendarCoverage.spans([(1,2),(4,5)],start:1,end:5),true)
        XCTAssertEqual(CalendarCoverage.spans([(2,6)],start:1,end:5),false)
    }
    func testEdgeCase() {
    XCTAssertTrue(CalendarCoverage.spans([(0, 9), (2, 3)], start: 0, end: 9))
    XCTAssertFalse(CalendarCoverage.spans([(1, 4)], start: 1, end: 5))
    XCTAssertTrue(CalendarCoverage.spans([(-7, 7)], start: -7, end: 7))
}
}
