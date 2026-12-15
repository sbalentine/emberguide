import XCTest
@testable import EmberGuideCore
final class JournalCursorTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(JournalCursor.filter([3,1,4],after:1),[3,4])
        XCTAssertEqual(JournalCursor.filter([1,2],after:nil),[1,2])
    }
    func testEdgeCase() {
    let sample = [5, 2, 9, 2, 7]
    XCTAssertEqual(JournalCursor.filter(sample, after: 2), [5, 9, 7])
    XCTAssertEqual(JournalCursor.filter(sample, after: 9), [])
    XCTAssertEqual(JournalCursor.filter([], after: 0), [])
    XCTAssertTrue(JournalCursor.filter(sample, after: nil) == sample)
    XCTAssertNotEqual(JournalCursor.filter(sample, after: 1), [2, 5, 7, 9])
}
}
