import XCTest
@testable import EmberGuideCore
final class ParityJournalCursorRecoveryTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(JournalCursorRecovery.gap(cursor:0, first:1), 0) }
    func testBoundary1() { XCTAssertEqual(JournalCursorRecovery.gap(cursor:4, first:9), 4) }
}
