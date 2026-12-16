import XCTest
@testable import EmberGuideCore
final class ParityCalendarFilterTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CalendarFilter.visible("Morning Tea", "Breakfast", nil, ["a Break"]), false) }
    func testBoundary1() { XCTAssertEqual(CalendarFilter.visible("Seminar", "Spring Term", "Hall B", []), true) }
}
