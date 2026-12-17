import XCTest
@testable import EmberGuideCore
final class JournalCommentDeltaTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(JournalCommentDelta.added(before:[2:[1]],after:[2:[1,3],4:[5]]),[2:[3]])
        XCTAssertEqual(JournalCommentDelta.added(before:[:],after:[:]),[:])
    }
    func testEdgeCase() {
        let before = [7: [1, 2]]
        let after = [7: [2, 1, 4]]
        XCTAssertEqual(JournalCommentDelta.added(before: before, after: after), [7: [4]])
        XCTAssertTrue(JournalCommentDelta.added(before: [7: [1]], after: [7: [1]]).isEmpty)
    }
}
