import XCTest
@testable import EmberGuideCore
final class ParityJournalUnreadBadgeTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(JournalUnreadBadge.counts(rows:[(5,"a"),(5,"b"),(6,"a")],after:4), ["a":2]) }
    func testBoundary1() { XCTAssertEqual(JournalUnreadBadge.counts(rows:[(3,"due"),(3,"grade"),(4,"due")],after:2), ["due":2]) }
}
