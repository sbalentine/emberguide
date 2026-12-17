import XCTest
@testable import EmberGuideCore
final class CalendarRecurrenceIntervalTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CalendarRecurrenceInterval.interval(raw:" 3x"),3)
        XCTAssertEqual(CalendarRecurrenceInterval.interval(raw:nil),1)
        XCTAssertEqual(CalendarRecurrenceInterval.interval(raw:"-4"),1)
        XCTAssertEqual(CalendarRecurrenceInterval.interval(raw:"0"),1)
    }
    func testEdgeCase() {
    XCTAssertEqual(CalendarRecurrenceInterval.interval(raw: "  007"), 7)
    XCTAssertEqual(CalendarRecurrenceInterval.interval(raw: "+2"), 2)
    XCTAssertEqual(CalendarRecurrenceInterval.interval(raw: " -0"), 1)
    XCTAssertEqual(CalendarRecurrenceInterval.interval(raw: "x"), 1)
}
}
