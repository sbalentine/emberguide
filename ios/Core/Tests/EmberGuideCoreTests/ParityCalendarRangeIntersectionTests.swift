import XCTest
@testable import EmberGuideCore
final class ParityCalendarRangeIntersectionTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CalendarRangeIntersection.days(start:0, end:10, from:2, to:4), 3) }
    func testBoundary1() { XCTAssertEqual(CalendarRangeIntersection.days(start:5, end:9, from:0, to:4), 0) }
}
