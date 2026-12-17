import XCTest
@testable import EmberGuideCore
final class JournalCursorRecoveryTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(JournalCursorRecovery.gap(cursor:2,first:8),5)
        XCTAssertEqual(JournalCursorRecovery.gap(cursor:3,first:nil),0)
    }
    func testEdgeCase() {
        XCTAssertEqual(JournalCursorRecovery.gap(cursor: 7, first: 7), 0)
        XCTAssertEqual(JournalCursorRecovery.gap(cursor: 0, first: 3), 2)
        XCTAssertEqual(JournalCursorRecovery.gap(cursor: 5, first: 1), 0)
    }
}
