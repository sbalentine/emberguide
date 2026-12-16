import XCTest
@testable import EmberGuideCore
final class ParityMonthOccurrenceTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(MonthOccurrence.offset(firstWeekday:4, byDay:"1SU"), 3) }
    func testBoundary1() { XCTAssertNil(MonthOccurrence.offset(firstWeekday:0, byDay:"")) }
}
