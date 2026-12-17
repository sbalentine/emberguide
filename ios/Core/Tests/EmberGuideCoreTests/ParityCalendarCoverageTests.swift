import XCTest
@testable import EmberGuideCore
final class ParityCalendarCoverageTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CalendarCoverage.spans([(1, 3), (5, 7)], start: 2, end: 6), true) }
    func testBoundary1() { XCTAssertEqual(CalendarCoverage.spans([(0, 4), (2, 6)], start: 0, end: 7), false) }
}
