import XCTest
@testable import EmberGuideCore
final class ParityJournalCursorTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(JournalCursor.filter([0, -3, 0, 8], after: 0), [8]) }
    func testBoundary1() { XCTAssertEqual(JournalCursor.filter([-2, 4, -2, 4], after: -2), [4, 4]) }
}
