import XCTest
@testable import EmberGuideCore
final class ParityCalendarWindowTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CalendarWindow.indices([(1,2),(5,6),(3,4)], today:2, days:2, limit:10), [0,2]) }
    func testBoundary1() { XCTAssertEqual(CalendarWindow.indices([(2,5),(3,3),(6,8)], today:3, days:0, limit:nil), [0,1]) }
}
