import XCTest
@testable import EmberGuideCore
final class ParityCalendarReuseTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CalendarReuse.action(configured: true, sameFeed: true, age: 901, forced: false, failed: false), "fetch") }
    func testBoundary1() { XCTAssertEqual(CalendarReuse.action(configured: true, sameFeed: true, age: nil, forced: false, failed: false), "fetch") }
}
