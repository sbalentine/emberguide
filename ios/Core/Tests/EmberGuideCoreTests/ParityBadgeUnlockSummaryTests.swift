import XCTest
@testable import EmberGuideCore
final class ParityBadgeUnlockSummaryTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(BadgeUnlockSummary.groups(rows: [("a", 3), ("a", 3), ("b", 4)], after: 3), ["b":1]) }
    func testBoundary1() { XCTAssertEqual(BadgeUnlockSummary.groups(rows: [("n", -1), ("n", 0), ("m", 0)], after: -2), ["n":2, "m":1]) }
}
