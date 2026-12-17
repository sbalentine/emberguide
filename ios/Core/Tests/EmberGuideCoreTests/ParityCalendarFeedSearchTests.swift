import XCTest
@testable import EmberGuideCore
final class ParityCalendarFeedSearchTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CalendarFeedSearch.matching(rows:[("Open Day","Campus",""),("","","Open Day")], keyword:"day campus"), [0]) }
    func testBoundary1() { XCTAssertEqual(CalendarFeedSearch.matching(rows:[], keyword:"hall"), []) }
}
