import XCTest
@testable import EmberGuideCore
final class ParityCalendarEventEligibilityTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CalendarEventEligibility.indices(rows:[(nil, "Skip"), (0, "Zero"), (2, "")]), [1]) }
    func testBoundary1() { XCTAssertEqual(CalendarEventEligibility.indices(rows:[(3, "A"), (nil, ""), (3, "B")]), [0, 2]) }
}
