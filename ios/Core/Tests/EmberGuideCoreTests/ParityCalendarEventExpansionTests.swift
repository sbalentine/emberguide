import XCTest
@testable import EmberGuideCore
final class ParityCalendarEventExpansionTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CalendarEventExpansion.ranges(start:0, endExclusive:4, repeats:[9]), [[0,3],[9,12]]) }
    func testBoundary1() { XCTAssertEqual(CalendarEventExpansion.ranges(start:3, endExclusive:3, repeats:[5,1]), [[3,3],[5,5],[1,1]]) }
}
