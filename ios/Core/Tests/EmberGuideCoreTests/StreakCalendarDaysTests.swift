import XCTest
@testable import EmberGuideCore
final class StreakCalendarDaysTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(StreakCalendarDays.days(rows:[(4,false,nil),(3,true,0),(2,true,nil),(1,true,0)]),[3])
        XCTAssertEqual(StreakCalendarDays.days(rows:[(2,true,1),(1,true,0)]),[])
    }
    func testEdgeCase() {
    let result = StreakCalendarDays.days(rows: [(3, true, 0), (2, true, 0), (1, true, 0)])
    XCTAssertEqual(result, [3, 2, 1])
}
}
