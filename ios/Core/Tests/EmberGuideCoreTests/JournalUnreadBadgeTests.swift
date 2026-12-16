import XCTest
@testable import EmberGuideCore
final class JournalUnreadBadgeTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(JournalUnreadBadge.counts(rows:[(2,"grade"),(2,"grade"),(3,"due")],after:1),["grade":1,"due":1])
        XCTAssertEqual(JournalUnreadBadge.counts(rows:[(2,"x")],after:2),[:])
    }
    func testEdgeCase() {
    XCTAssertEqual(
        JournalUnreadBadge.counts(rows: [(7, "due"), (7, "due"), (9, "grade"), (9, "due")], after: 6),
        ["due": 1, "grade": 1]
    )
    XCTAssertEqual(JournalUnreadBadge.counts(rows: [], after: 0), [:])
    XCTAssertEqual(JournalUnreadBadge.counts(rows: [(3, "x")], after: 3), [:])
    XCTAssertEqual(JournalUnreadBadge.counts(rows: [(-4, "late")], after: -9).count, 1)
}
}
