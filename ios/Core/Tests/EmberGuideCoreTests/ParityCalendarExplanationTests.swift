import XCTest
@testable import EmberGuideCore
final class ParityCalendarExplanationTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CalendarExplanation.text("not_configured", spans: true), "Weekday estimate: no calendar connected. Manual overrides still apply.") }
    func testBoundary1() { XCTAssertEqual(CalendarExplanation.text("", spans: false), "Calendar-adjusted estimate: the feed does not span the full school year.") }
}
