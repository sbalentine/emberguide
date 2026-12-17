import XCTest
@testable import EmberGuideCore
final class CalendarWindowTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CalendarWindow.indices([(0,2),(1,4),(7,8),(8,10)],today:4,days:3,limit:nil),[1,2])
        XCTAssertEqual(CalendarWindow.indices([(1,4),(4,7)],today:4,days:3,limit:1),[0])
    }
    func testEdgeCase() {
    XCTAssertEqual(CalendarWindow.indices([(0, 2), (1, 4)], today: 1, days: 3, limit: 0), [])
}
}
