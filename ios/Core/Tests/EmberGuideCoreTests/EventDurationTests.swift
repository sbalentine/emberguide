import XCTest
@testable import EmberGuideCore
final class EventDurationTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(EventDuration.lastDay(10,13),12)
        XCTAssertEqual(EventDuration.lastDay(10,nil),10)
        XCTAssertEqual(EventDuration.lastDay(10,8),10)
    }
    func testEdgeCase() {
        XCTAssertEqual(EventDuration.lastDay(5, 6), 5)
        XCTAssertEqual(EventDuration.lastDay(-3, 2), 1)
        XCTAssertEqual(EventDuration.lastDay(0, 0), 0)
        XCTAssertEqual(EventDuration.lastDay(7, 7), 7)
        XCTAssertEqual(EventDuration.lastDay(-10, -4), -5)
    }
}
