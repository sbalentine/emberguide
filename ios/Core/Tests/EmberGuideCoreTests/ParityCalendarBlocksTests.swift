import XCTest
@testable import EmberGuideCore
final class ParityCalendarBlocksTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CalendarBlocks.events(["BEGIN:VEVENT","SUMMARY:Algebra","END:VEVENT","SUMMARY:Ignored","BEGIN:VEVENT","SUMMARY:Geometry","END:VEVENT"]), [["SUMMARY:Algebra"],["SUMMARY:Geometry"]]) }
    func testBoundary1() { XCTAssertEqual(CalendarBlocks.events(["BEGIN:VEVENT","SUMMARY:Unfinished"]), []) }
}
