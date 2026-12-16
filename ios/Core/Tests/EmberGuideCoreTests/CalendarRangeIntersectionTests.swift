import XCTest
@testable import EmberGuideCore
final class CalendarRangeIntersectionTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CalendarRangeIntersection.days(start:1,end:5,from:5,to:9),1)
        XCTAssertEqual(CalendarRangeIntersection.days(start:2,end:1,from:0,to:3),0)
    }
    func testEdgeCase() {
        XCTAssertEqual(CalendarRangeIntersection.days(start: 4, end: 8, from: 9, to: 12), 0)
        XCTAssertEqual(CalendarRangeIntersection.days(start: 3, end: 3, from: 3, to: 3), 1)
        XCTAssertEqual(CalendarRangeIntersection.days(start: 7, end: 2, from: 0, to: 9), 0)
    }
}
