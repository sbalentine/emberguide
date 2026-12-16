import XCTest
@testable import EmberGuideCore
final class ParityCalendarRecurrenceIntervalTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CalendarRecurrenceInterval.interval(raw:""), 1) }
    func testBoundary1() { XCTAssertEqual(CalendarRecurrenceInterval.interval(raw:"  42"), 42) }
}
