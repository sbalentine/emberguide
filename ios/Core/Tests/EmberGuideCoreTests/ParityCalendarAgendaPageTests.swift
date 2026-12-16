import XCTest
@testable import EmberGuideCore
final class ParityCalendarAgendaPageTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CalendarAgendaPage.ids(rows:[(20,2,5),(21,5,8),(22,9,12)],today:5,days:3,offset:0,limit:5), [20, 21]) }
    func testBoundary1() { XCTAssertEqual(CalendarAgendaPage.ids(rows:[(30,1,10),(31,6,20)],today:6,days:4,offset:0,limit:-1), []) }
}
