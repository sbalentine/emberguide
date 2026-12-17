import XCTest
@testable import EmberGuideCore
final class CalendarReuseTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CalendarReuse.action(configured:true,sameFeed:true,age:899,forced:false,failed:false),"fresh")
        XCTAssertEqual(CalendarReuse.action(configured:true,sameFeed:true,age:900,forced:false,failed:false),"fetch")
        XCTAssertEqual(CalendarReuse.action(configured:true,sameFeed:false,age:0,forced:true,failed:true),"unavailable")
        XCTAssertEqual(CalendarReuse.action(configured:true,sameFeed:true,age:0,forced:true,failed:true),"stale")
    }
    func testEdgeCase() {
    XCTAssertEqual(CalendarReuse.action(configured: false, sameFeed: true, age: 0, forced: false, failed: false), "not_configured")
    XCTAssertEqual(CalendarReuse.action(configured: true, sameFeed: true, age: nil, forced: false, failed: true), "unavailable")
    XCTAssertEqual(CalendarReuse.action(configured: true, sameFeed: false, age: 10, forced: false, failed: false), "fetch")
}
}
