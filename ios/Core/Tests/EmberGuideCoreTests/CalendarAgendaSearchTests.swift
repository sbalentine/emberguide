import XCTest
@testable import EmberGuideCore
final class CalendarAgendaSearchTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CalendarAgendaSearch.ids(rows:[(1,"Art","","Gym"),(2,"Art","","Hall")],query:"gym ART"),[1])
        XCTAssertEqual(CalendarAgendaSearch.ids(rows:[(4,"","","")],query:" "),[4])
    }
    func testEdgeCase() {
        let rows: [(Int, String, String, String)] = [
            (7, "Spring Fling", "Outdoors", "Park"),
            (8, "", "", "")
        ]
        XCTAssertEqual(CalendarAgendaSearch.ids(rows: rows, query: "fling PARK"), [7])
        XCTAssertEqual(CalendarAgendaSearch.ids(rows: rows, query: "   "), [7, 8])
        XCTAssertTrue(CalendarAgendaSearch.ids(rows: [], query: "anything").isEmpty)
    }
}
