import XCTest
@testable import EmberGuideCore
final class ParityBadgeProgressRemainingTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(BadgeProgressRemaining.next(goals:[5,10,15], value:5, earned:[5,10]), 15) }
    func testBoundary1() { XCTAssertEqual(BadgeProgressRemaining.next(goals:[9,1,5], value:0, earned:[]), 1) }
}
