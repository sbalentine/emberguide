import XCTest
@testable import EmberGuideCore
final class ParityCalendarOngoingEventsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CalendarOngoingEvents.ids(rows:[(3,1,4),(4,4,6),(5,2,2)],today:4), [3]) }
    func testBoundary1() { XCTAssertEqual(CalendarOngoingEvents.ids(rows:[(6,0,9),(7,9,9),(8,3,8)],today:5), [6,8]) }
}
