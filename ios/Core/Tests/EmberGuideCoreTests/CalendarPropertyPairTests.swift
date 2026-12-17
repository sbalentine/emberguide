import XCTest
@testable import EmberGuideCore
final class CalendarPropertyPairTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CalendarPropertyPair.pair(line:"DTSTART;VALUE=DATE:20261201"),["DTSTART","20261201"])
        XCTAssertEqual(CalendarPropertyPair.pair(line:"SUMMARY:A:B"),["SUMMARY","A:B"])
        XCTAssertNil(CalendarPropertyPair.pair(line:"UID:123"))
    }
    func testEdgeCase() {
    XCTAssertEqual(
        CalendarPropertyPair.pair(line: "RRULE;X=1:FREQ=WEEKLY;BYDAY=MO"),
        ["RRULE", "FREQ=WEEKLY;BYDAY=MO"]
    )
    XCTAssertNil(CalendarPropertyPair.pair(line: "DTSTART;VALUE=DATE"))
    XCTAssertNil(CalendarPropertyPair.pair(line: "rrule:FREQ=DAILY"))
}
}
