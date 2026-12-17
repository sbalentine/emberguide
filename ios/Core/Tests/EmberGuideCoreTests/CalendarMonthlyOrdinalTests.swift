import XCTest
@testable import EmberGuideCore
final class CalendarMonthlyOrdinalTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CalendarMonthlyOrdinal.day(firstWeekday:0,target:1,ordinal:2,length:30),9)
        XCTAssertNil(CalendarMonthlyOrdinal.day(firstWeekday:0,target:6,ordinal:5,length:28))
    }
    func testEdgeCase() {
    XCTAssertEqual(CalendarMonthlyOrdinal.day(firstWeekday: 6, target: 0, ordinal: 1, length: 31), 2)
    XCTAssertEqual(CalendarMonthlyOrdinal.day(firstWeekday: 3, target: 3, ordinal: 4, length: 31), 22)
    XCTAssertNil(CalendarMonthlyOrdinal.day(firstWeekday: 0, target: 1, ordinal: 6, length: 31))
    XCTAssertNil(CalendarMonthlyOrdinal.day(firstWeekday: 0, target: 0, ordinal: 1, length: 0))
}
}
