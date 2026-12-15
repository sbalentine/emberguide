import XCTest
@testable import EmberGuideCore
final class CalendarBlocksTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CalendarBlocks.events(["BEGIN:VCALENDAR","BEGIN:VEVENT","SUMMARY:Test","END:VEVENT","BEGIN:VEVENT","ignored"]),[["SUMMARY:Test"]])
        XCTAssertEqual(CalendarBlocks.events(["END:VEVENT"]),[])
    }
    func testEdgeCase() {
        XCTAssertEqual(CalendarBlocks.events(["BEGIN:VEVENT","a","BEGIN:VEVENT","b","END:VEVENT"]),[["b"]])
    }
}
