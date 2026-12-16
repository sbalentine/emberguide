import XCTest
@testable import EmberGuideCore
final class CalendarAgendaPageTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CalendarAgendaPage.ids(rows:[(1,0,1),(2,1,2),(3,3,4)],today:1,days:2,offset:1,limit:1),[2])
        XCTAssertEqual(CalendarAgendaPage.ids(rows:[],today:1,days:5,offset:0,limit:0),[])
    }
    func testEdgeCase() {
        let rows = [(7, 2, 5), (8, 6, 9)]
        XCTAssertEqual(CalendarAgendaPage.ids(rows: rows, today: 3, days: 3, offset: 0, limit: 0), [])
        XCTAssertEqual(CalendarAgendaPage.ids(rows: rows, today: 3, days: 3, offset: 1, limit: 5), [8])
        XCTAssertEqual(CalendarAgendaPage.ids(rows: rows, today: 3, days: 3, offset: -2, limit: 2), [7, 8])
    }
}
