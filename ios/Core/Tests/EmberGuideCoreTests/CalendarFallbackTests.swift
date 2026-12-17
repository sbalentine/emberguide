import XCTest
@testable import EmberGuideCore
final class CalendarFallbackTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CalendarFallback.status(feed:"x",cached:"y",failed:true),"unavailable")
        XCTAssertEqual(CalendarFallback.status(feed:"x",cached:"x",failed:true),"stale")
        XCTAssertEqual(CalendarFallback.status(feed:"",cached:nil,failed:false),"not_configured")
    }
    func testEdgeCase() {
    XCTAssertEqual(CalendarFallback.status(feed: "x", cached: "y", failed: false), "fresh")
}
}
