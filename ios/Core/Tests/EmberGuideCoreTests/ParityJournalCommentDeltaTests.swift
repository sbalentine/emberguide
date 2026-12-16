import XCTest
@testable import EmberGuideCore
final class ParityJournalCommentDeltaTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(JournalCommentDelta.added(before:[3:[5,6]], after:[3:[6,5,7,8]]), [3:[7,8]]) }
    func testBoundary1() { XCTAssertEqual(JournalCommentDelta.added(before:[1:[2,3],4:[9]], after:[1:[2,3]]), [:]) }
}
