import XCTest
@testable import EmberGuideCore
final class ParityCalendarMonthlyOrdinalTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CalendarMonthlyOrdinal.day(firstWeekday:2, target:5, ordinal:3, length:31), 18) }
    func testBoundary1() { XCTAssertNil(CalendarMonthlyOrdinal.day(firstWeekday:1, target:2, ordinal:5, length:28)) }
}
