import XCTest
@testable import EmberGuideCore
final class CalendarExplanationTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CalendarExplanation.text("not_configured",spans:false),"Weekday estimate: no calendar connected. Manual overrides still apply.")
        XCTAssertEqual(CalendarExplanation.text("fresh",spans:false),"Calendar-adjusted estimate: the feed does not span the full school year.")
    }
    func testEdgeCase() {
    XCTAssertEqual(CalendarExplanation.text("stale", spans: true), "Calendar-adjusted estimate: refresh failed; using older calendar data.")
    XCTAssertEqual(CalendarExplanation.text("unavailable", spans: true), "Weekday estimate: calendar unavailable. Manual overrides still apply.")
    XCTAssertEqual(CalendarExplanation.text("fresh", spans: true), "Calendar-adjusted estimate: review detected closures; the feed may omit some no-school days.")
    XCTAssertNotEqual(CalendarExplanation.text("fresh", spans: true), CalendarExplanation.text("fresh", spans: false))
}
}
