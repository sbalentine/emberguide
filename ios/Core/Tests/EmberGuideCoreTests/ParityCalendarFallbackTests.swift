import XCTest
@testable import EmberGuideCore
final class ParityCalendarFallbackTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CalendarFallback.status(feed:"", cached:"x", failed:true), "not_configured") }
    func testBoundary1() { XCTAssertEqual(CalendarFallback.status(feed:"x", cached:nil, failed:true), "unavailable") }
}
