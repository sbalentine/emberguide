import XCTest
@testable import EmberGuideCore
final class BadgeProgressRemainingTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(BadgeProgressRemaining.next(goals:[20,5,10],value:5,earned:[10]),20)
        XCTAssertNil(BadgeProgressRemaining.next(goals:[3],value:5,earned:[]))
    }
    func testEdgeCase() {
        XCTAssertEqual(BadgeProgressRemaining.next(goals: [7, 7, 12], value: 7, earned: [7]), 12)
        XCTAssertNil(BadgeProgressRemaining.next(goals: [], value: 3, earned: []))
    }
}
