import XCTest
@testable import EmberGuideCore
final class PlannerDueCountdownTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(PlannerDueCountdown.minutes(due:[1:10,2:12,3:15],now:11,window:2),[2:1])
        XCTAssertEqual(PlannerDueCountdown.minutes(due:[:],now:1,window:0),[:])
    }
    func testEdgeCase() {
    let result = PlannerDueCountdown.minutes(due: [7: 20, 8: 30], now: 20, window: 5)
    XCTAssertEqual(result, [7: 0])
}
}
