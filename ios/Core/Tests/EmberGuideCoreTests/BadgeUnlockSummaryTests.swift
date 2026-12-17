import XCTest
@testable import EmberGuideCore
final class BadgeUnlockSummaryTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(BadgeUnlockSummary.groups(rows:[("a",2),("b",1),("a",4)],after:1),["a":2])
        XCTAssertEqual(BadgeUnlockSummary.groups(rows:[],after:0),[:])
    }
    func testEdgeCase() {
        let rows = [("x", 3), ("y", 3), ("x", 1)]
        XCTAssertEqual(BadgeUnlockSummary.groups(rows: rows, after: 3), [:])
        XCTAssertEqual(BadgeUnlockSummary.groups(rows: [("x", 5), ("x", 7)], after: 4), ["x": 2])
    }
}
