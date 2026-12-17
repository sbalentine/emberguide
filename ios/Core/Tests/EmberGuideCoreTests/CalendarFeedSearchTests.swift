import XCTest
@testable import EmberGuideCore
final class CalendarFeedSearchTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CalendarFeedSearch.matching(rows:[("Early","Start",""),("Test","","Hall")],keyword:"early start"),[0])
        XCTAssertEqual(CalendarFeedSearch.matching(rows:[("Fair","","Gym")],keyword:"GYM"),[0])
    }
    func testEdgeCase() {
    let rows = [("Alpha", "Beta", "Gamma"), ("Delta", "Epsilon", "")]
    XCTAssertEqual(CalendarFeedSearch.matching(rows: rows, keyword: "a beta"), [0])
    XCTAssertEqual(CalendarFeedSearch.matching(rows: rows, keyword: "zeta"), [])
}
}
