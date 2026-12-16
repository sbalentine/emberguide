import XCTest
@testable import EmberGuideCore
final class ParityStreakCalendarDaysTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(StreakCalendarDays.days(rows:[]), []) }
    func testBoundary1() { XCTAssertEqual(StreakCalendarDays.days(rows:[(6,true,0),(5,false,0),(4,true,0)]), [6,4]) }
}
