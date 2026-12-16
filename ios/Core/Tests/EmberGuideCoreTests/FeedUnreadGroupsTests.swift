import XCTest
@testable import EmberGuideCore
final class FeedUnreadGroupsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(FeedUnreadGroups.counts(rows:[(1,"x"),(2,"y"),(3,"y")],after:1),["y":2])
        XCTAssertEqual(FeedUnreadGroups.counts(rows:[(2,"x")],after:nil),["x":1])
    }
    func testEdgeCase() {
        XCTAssertEqual(FeedUnreadGroups.counts(rows: [], after: 0), [:])
        let rows = [(7, "alpha"), (7, "alpha"), (3, "beta")]
        XCTAssertEqual(FeedUnreadGroups.counts(rows: rows, after: 3), ["alpha": 2])
        XCTAssertTrue(FeedUnreadGroups.counts(rows: rows, after: 7).isEmpty)
        XCTAssertEqual(FeedUnreadGroups.counts(rows: rows, after: nil).count, 2)
    }
}
