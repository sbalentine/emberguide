import XCTest
@testable import EmberGuideCore
final class CalendarOngoingEventsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CalendarOngoingEvents.ids(rows:[(1,1,2),(2,2,2),(3,1,1)],today:2),[1])
        XCTAssertEqual(CalendarOngoingEvents.ids(rows:[],today:1),[])
    }
    func testEdgeCase() {
    let rows = [(1, 0, 5), (2, 3, 3), (3, 2, 7)]
    XCTAssertEqual(CalendarOngoingEvents.ids(rows: rows, today: 4), [1, 3])
}
}
