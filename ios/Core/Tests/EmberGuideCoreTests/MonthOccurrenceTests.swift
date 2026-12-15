import XCTest
@testable import EmberGuideCore
final class MonthOccurrenceTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(MonthOccurrence.offset(firstWeekday:6,byDay:"2MO"),9)
        XCTAssertEqual(MonthOccurrence.offset(firstWeekday:0,byDay:"5SU"),28)
        XCTAssertNil(MonthOccurrence.offset(firstWeekday:1,byDay:"6FR"))
    }
    func testEdgeCase() {
    XCTAssertEqual(MonthOccurrence.offset(firstWeekday: 1, byDay: "5SU"), 34)
    XCTAssertEqual(MonthOccurrence.offset(firstWeekday: 0, byDay: "1TU"), 2)
    XCTAssertNil(MonthOccurrence.offset(firstWeekday: 0, byDay: "6TU"))
}
}
