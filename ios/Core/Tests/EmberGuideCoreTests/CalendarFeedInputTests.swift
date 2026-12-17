import XCTest
@testable import EmberGuideCore
final class CalendarFeedInputTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CalendarFeedInput.normalize(raw:" https://example.org/events "),"https://example.org/events")
        XCTAssertNil(CalendarFeedInput.normalize(raw:"https://me@example.org/x"))
        XCTAssertEqual(CalendarFeedInput.normalize(raw:" "),"")
        XCTAssertNil(CalendarFeedInput.normalize(raw:"file:///tmp/a"))
    }
    func testEdgeCase() {
    XCTAssertEqual(CalendarFeedInput.normalize(raw: "http://example.org:8080/feed.ics"), "http://example.org:8080/feed.ics")
    XCTAssertNil(CalendarFeedInput.normalize(raw: "https://user:pass@example.org/feed"))
    XCTAssertEqual(CalendarFeedInput.normalize(raw: "\t\n"), "")
}
}
