import XCTest
@testable import EmberGuideCore
final class ParityCalendarFeedInputTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CalendarFeedInput.normalize(raw: "https://example.org"), "https://example.org") }
    func testBoundary1() { XCTAssertNil(CalendarFeedInput.normalize(raw: "/calendar/feed.ics")) }
}
