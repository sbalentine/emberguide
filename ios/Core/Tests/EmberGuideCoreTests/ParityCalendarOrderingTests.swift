import XCTest
@testable import EmberGuideCore
final class ParityCalendarOrderingTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CalendarOrdering.indices(feed:[(7,"B"),(7,"A")],manual:[(7,"A")]), [1,2,0]) }
    func testBoundary1() { XCTAssertEqual(CalendarOrdering.indices(feed:[(1,"B"),(1,"A")],manual:[]), [1,0]) }
}
