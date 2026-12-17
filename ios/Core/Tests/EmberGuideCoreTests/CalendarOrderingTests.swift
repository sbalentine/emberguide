import XCTest
@testable import EmberGuideCore
final class CalendarOrderingTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CalendarOrdering.indices(feed:[(2,"B"),(1,"Z")],manual:[(2,"A")]),[1,2,0])
        XCTAssertEqual(CalendarOrdering.indices(feed:[],manual:[]),[])
    }
    func testEdgeCase() {
    let result = CalendarOrdering.indices(feed: [(3, "A"), (3, "A")], manual: [(3, "A")])
    XCTAssertEqual(result, [0, 1, 2])
}
}
