import XCTest
@testable import EmberGuideCore
final class ParityCalendarGridOffsetsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CalendarGridOffsets.offsets(firstWeekday:2, weekStart:1, count:5), [nil, 1, 2, 3, 4, 5, nil]) }
    func testBoundary1() { XCTAssertEqual(CalendarGridOffsets.offsets(firstWeekday:4, weekStart:4, count:7), [1, 2, 3, 4, 5, 6, 7]) }
}
